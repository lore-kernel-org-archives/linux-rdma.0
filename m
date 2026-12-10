Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796935038;
	b=qjr1BbIgdlzv3x7oz1yRDYxAjKbMpQ2WZ6oX2ENKBgf6JIuHkgElsynNX/Sm14JwsFy8
	 0FamrWSayPwUrVfHDPIzzRKpMw5wiEZnL4QQd90JBoPwIyq2yk/ME5h7G0bugQACSrPSZ
	 OrQUzWMZvfmIlbNB3L0cy/A78X5mCH2j1TVP+Hps0Iq3Uvll9Ow6WW/iWnXv892H1Iryt
	 3WiezAP7O81iY4ErLpeG1eNPXXkwuhyvfszKaeua1Z7azJakR9lf8uGzIGTGr+fayWJyO
	 FU3hcANNutHJ2VTPtPkD8pAiMOaHdQyYBr5rkTxklUO8BYwhQ5jzKWgu2hHrHCgFT6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796935038;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=NIo/0M21Yt5IiIa7R36ZamD7YXfai8R/82tJ/flgGrk=;
	b=5YDPljQOBszGdOVDmc34IUm82ndNJjfkytBO5xpvIDNnHMiFsH/lUtiZT96eAZLPjTBk
	 7z7oNxuUFn6MAbUjTI5BOAxr5zCVYJqQ9RGswLFu8uwZv94mP2HEymfP/p+VD48Iw27ge
	 1N7wGjlewG65GwMV7tN09qpx9hNUhEL9tkjdHJuT1xVwPQHlkz79DOhEF9sg6yaGb5qgz
	 lSkhlJIEKiQB9gLEEsDnH+69ZalRpgJ4xUMc7BKWk2UdyNUDrYztjrL8ca+3uleMXTcId
	 mTF4Sxt4VCfHOzO+RSvqO6obh5qm5pEgqWPUkCZwm/+7m0dT6krkyNbsb39XqhX1vsw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Z9Sk6/bx";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 421EA606A6AF;
	Thu, 10 Dec 2026 20:37:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Z9Sk6/bx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 019CE1F00A13;
	Thu, 10 Dec 2026 20:37:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796935037;
	bh=NIo/0M21Yt5IiIa7R36ZamD7YXfai8R/82tJ/flgGrk=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=Z9Sk6/bxuBzXR4OR90z8E7QNjObM8SauUuuSVChK8Ko2pqz0D7l9VK+8GSPMJYSmX
	 94ZleSB48kzSdELjdIK41baffUCplUiSmfkV8HrV6P/SqlLa/rsCE+Q8heUAFyZNQt
	 5z3d/TT3SdCnijS32U2+cxvWbrnZGTNgF7A5/rtVCydUMuBrpvqo9xJB8/DAZoLCvA
	 ByF2sp62VpRoGLK87+0ILE7wdNKzch+aNTMuoicPIeI2hWjH/MiNFBlq6mUAlHGCYD
	 nnvO/yIWU4lVw+4W01Jv/3353D7hkdODzxpG2rddATf5Edgq0Km7iHq4qec3nkzu2j
	 VcBwVLeieWGbw==
Subject: Re: [PATCH net-next V5 5/7] selftests: drv-net: psp: Extract shared
 helpers into psp_lib.py
From: netdev-bot+sashiko@kernel.org
To: tariqt@nvidia.com
Cc: andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, netdev@vger.kernel.org, pabeni@redhat.com,
 willemb@google.com, aleksandr.loktionov@intel.com, alazar@nvidia.com,
 bjorn@kernel.org, borisp@nvidia.com, cjubran@nvidia.com, cratiu@nvidia.com,
 daniel.zahka@gmail.com, dtatulea@nvidia.com, gal@nvidia.com, leon@kernel.org,
 linux-kernel@vger.kernel.org, linux-kselftest@vger.kernel.org,
 linux-rdma@vger.kernel.org, maciej.fijalkowski@intel.com, mbloch@nvidia.com,
 narcisav.kernel@gmail.com, petrm@nvidia.com, saeedm@nvidia.com,
 shuah@kernel.org, skhan@linuxfoundation.org, horms@kernel.org,
 sdf.kernel@gmail.com, willemdebruijn.kernel@gmail.com, witu@nvidia.com
Date: Thu, 10 Dec 2026 20:37:15 +0000
Message-ID: <179693503551.3148.14189358281466008519@kernel.org>
In-Reply-To: <20261207203614.1309090-6-tariqt@nvidia.com>
References: <20261207203614.1309090-6-tariqt@nvidia.com>
X-sashiko-severity: Medium
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Thank you for your contribution! Sashiko AI review found 3 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 1 · Low: 2

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] The refactor in tools/testing/selftests/drivers/net/psp.py is
  incomplete.
- [Low] The commit message says the 'logic for requiring a psp version'
  was put into the shared psp_lib.py.
- [Low] The docstring of `_establish_psp_conn()` in
  tools/testing/selftests/drivers/net/psp.py (line 487) still says…

--

selftests: drv-net: psp: Extract shared helpers into psp_lib.py

This patch moves init_psp_dev(), make_lo_conn() and a require_version()
helper out of psp.py into a new psp_lib.py, so a second PSP test file can
share them. psp.py now imports the helpers, and psp_lib.py is added to
TEST_FILES.

> diff --git a/tools/testing/selftests/drivers/net/psp.py b/tools/testing/selftests/drivers/net/psp.py
> index 67577f722b3b8..da0e697e08cb5 100755
> --- a/tools/testing/selftests/drivers/net/psp.py
> +++ b/tools/testing/selftests/drivers/net/psp.py
> @@ -11,7 +11,7 @@ import struct
>  import termios
>  import time
>  
> -from contextlib import contextmanager
> +from psp_lib import init_psp_dev, make_lo_conn, require_version

[Severity: Medium]
Do some call sites in psp.py still use the old underscore names? After
this patch only init_psp_dev and make_lo_conn are bound. The block between
assoc_twice() and data_send_bad_key() does not seem to have been converted.

These functions still call _init_psp_dev(cfg):

  _data_basic_send()
  rekey_rx_incomplete()
  rekey_tx_incomplete()
  rekey_rx_version_mismatch()
  rekey_tx_version_mismatch()
  rekey_rx_basic()
  rekey_tx_basic()
  rekey_both_sides()

rekey_rx_incomplete() and rekey_tx_incomplete() also still use
_make_lo_conn():

def rekey_rx_incomplete(cfg):
    ...
    _init_psp_dev(cfg)

    with _make_lo_conn() as s:

With the local definitions removed, won't each of these tests raise
NameError on its first line?

data_basic_send, rekey_rx_basic, rekey_tx_basic and rekey_both_sides are
listed explicitly in main():

    cases = [data_basic_send, data_mss_adjust,
             rekey_rx_basic, rekey_tx_basic, rekey_both_sides]

The other rekey_* tests are picked up through the rekey_ case prefix. So
every variant of these tests would fail on any PSP-capable device.

This also seems to contradict the commit message:

    No functional change for psp.py.

The same stale references are still there at the end of the series, after
"selftests: drv-net: Add PSP HW GRO conformance tests". No later patch in
the series seems to fix this.

[ ... ]

> @@ -203,34 +192,13 @@ def _get_stat(cfg, key):
>  # Test case boiler plate
>  #
>  
> -def _init_psp_dev(cfg, use_psp_ifindex=False):
> -    if not hasattr(cfg, 'psp_dev_id'):

[ ... ]

[Severity: Low]
This isn't a bug, but the docstring of _establish_psp_conn() in psp.py
still names the removed helper:

def _establish_psp_conn(cfg, version, ipver=None):
    """Establish a PSP connection and return after key exchange

    Requires _init_psp_dev() to have been called first.
    """

Should this now say init_psp_dev()? It is unchanged at the end of the
series.

[ ... ]

> diff --git a/tools/testing/selftests/drivers/net/psp_lib.py b/tools/testing/selftests/drivers/net/psp_lib.py
> new file mode 100644
> index 0000000000000..9e31047963e41
> --- /dev/null
> +++ b/tools/testing/selftests/drivers/net/psp_lib.py
> @@ -0,0 +1,70 @@

[ ... ]

> +def require_version(cfg, version):
> +    """Skip unless the device supports a PSP version.
> +
> +    Version 0 is required by the spec, so it never skips.  Before
> +    skipping, check that the kernel rejects the unsupported version
> +    properly - this is the only coverage that path gets.
> +    """

[Severity: Low]
The commit message says the logic for requiring a psp version moves into
the shared lib. However, psp.py imports require_version and never calls
it. Was the plan to convert the existing copies in psp.py?

psp.py still has three local versions of this logic, and they behave
differently.

_require_version() is kept. It only skips, without the EOPNOTSUPP check.
rekey_rx_version_mismatch() and rekey_tx_version_mismatch() still use it.

_establish_psp_conn() keeps an inline copy that matches the new
require_version():

    if version:
        name = cfg.pspnl.consts["version"].entries_by_val[version].name
        if name not in cfg.psp_info['psp-versions-cap']:
            with socket.socket(socket.AF_INET6, socket.SOCK_STREAM) as s:
                with ksft_raises(NlError) as cm:
    ...

_data_basic_send_netkit_psp_assoc() keeps another inline copy that only
skips.

_establish_psp_conn() still exercises the EOPNOTSUPP path. Is "this is
the only coverage that path gets" in the docstring above accurate?

pylint or ruff may also flag the unused require_version import. At the
end of the series psp.py still does not call require_version(). Only
psp_gro.py calls it.

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261207203614.1309090-1-tariqt%40nvidia.com
