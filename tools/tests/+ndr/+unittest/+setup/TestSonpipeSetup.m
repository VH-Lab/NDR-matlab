classdef TestSonpipeSetup < matlab.unittest.TestCase
% ndr.unittest.setup.TestSonpipeSetup - Option handling of ndr.setup.sonpipe
%
%   Checks the parts of ndr.setup.sonpipe that need no working Python:
%   the default pip source (sonpipe is not on PyPI, so the default must not
%   be the bare name 'sonpipe') and argument validation. The real install is
%   exercised by the test-smrx CI workflow.

	methods (Test)
		function testDefaultSourceIsGitHubArchive(tc)
			% Point the installer at a Python that does not exist: it reports the
			% source it would install, then fails cleanly without installing.
			tf = true; %#ok<NASGU>
			out = evalc(['tf = ndr.setup.sonpipe(''install'', true, ' ...
				'''python'', ''ndr-no-such-python-7f3a'');']);
			tc.verifyFalse(tf);
			tc.verifySubstring(out, ...
				'source: https://github.com/VH-Lab/sonpipe/archive/refs/heads/main.zip');
		end

		function testSourceOptionOverridesDefault(tc)
			tf = true; %#ok<NASGU>
			out = evalc(['tf = ndr.setup.sonpipe(''install'', true, ' ...
				'''python'', ''ndr-no-such-python-7f3a'', ''source'', ''my-spec'');']);
			tc.verifyFalse(tf);
			tc.verifySubstring(out, '(source: my-spec)');
		end

		function testUnknownOptionErrors(tc)
			tc.verifyError(@() ndr.setup.sonpipe('nosuchoption', 1), ...
				'ndr:setup:sonpipe:badArgs');
		end

		function testUnpairedOptionErrors(tc)
			tc.verifyError(@() ndr.setup.sonpipe('install'), ...
				'ndr:setup:sonpipe:badArgs');
		end
	end
end
