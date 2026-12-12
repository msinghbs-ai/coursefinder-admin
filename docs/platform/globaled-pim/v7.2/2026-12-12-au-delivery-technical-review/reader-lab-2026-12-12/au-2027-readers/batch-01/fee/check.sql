-- Read-only review. Zero rows mean that the pinned version is no longer active.
with patch as (
  select $patch${
  "fee": {
    "period": "year",
    "period_by_label": [
      {
        "re": "annual international student tuition fee",
        "period": "year"
      },
      {
        "re": "Total Tuition Fee \\(international students\\)",
        "period": "total"
      }
    ],
    "note": "Retain UTas annual fees. Read an explicit international total only when the accompanying standard annual rate is zero. Never convert the total to an annual fee."
  },
  "patterns": {
    "fee": "{year} (?:annual international student tuition fee:|Total Tuition Fee \\(international students\\):(?=\\s*\\$\\s?[1-9][0-9]{1,2},[0-9]{3} AUD\\*\\s+Tuition fee based on a rate of \\$0 AUD per standard, full-time year of study \\(100 credit points\\)\\.))\\s*\\$\\s?([0-9][0-9,]{3,})"
  }
}$patch$::jsonb as delta
), proposed as (
  select v.version,
    jsonb_set(jsonb_set(v.mapping, '{fee}', delta->'fee'),
              '{patterns,fee}', delta#>'{patterns,fee}') as mapping
  from pipeline.uni_adapter_mapping_versions v
  join pipeline.mapping_module_state s
    on s.provider_id=v.provider_id and s.module='fees' and s.active_version=v.version
  cross join patch
  where v.provider_id='719403bc-6957-4d21-af69-2b3b102df578'
    and v.state='active' and v.version=18
    and v.mapping->'fee'=$fee${"note":"the page prints the annual international fee for the named year and separately an indicative total; the annual figure is used (C44)","period":"year"}$fee$::jsonb
    and v.mapping#>>'{patterns,fee}'=$old${year} annual international student tuition fee:\s*\$\s?([0-9][0-9,]{3,})$old$
)
select version, security.uni_adapter_mapping_check_v1(mapping) as check_result
from proposed;
