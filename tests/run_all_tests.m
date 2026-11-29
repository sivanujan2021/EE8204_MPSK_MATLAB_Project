function run_all_tests()
%RUN_ALL_TESTS Execute project validation tests.
startup;
tests={@test_mapping,@test_noise_scaling,@test_theory,@test_passband_sign,@test_rrc};
for i=1:numel(tests)
    name=func2str(tests{i});
    fprintf('Running %s ... ',name);
    tests{i}();
    fprintf('PASS\n');
end
fprintf('All %d tests passed.\n',numel(tests));
end
