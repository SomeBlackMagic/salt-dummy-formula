{% import tpldir ~ "/map.jinja" as cfg %}

include:
  - .included

dummy_file:
  file.managed:
    - name: {{ cfg.test_file }}
    - contents: |
        grain={{ grains['os'] }}
        pillar={{ pillar.get('dummy:test', 'none') }}

dummy_exec:
  cmd.run:
    - name: echo exec-loaded
    - onchanges:
      - file: dummy_file

dummy_custom_state:
  dummy_state.present:
    - name: dummy-formula
