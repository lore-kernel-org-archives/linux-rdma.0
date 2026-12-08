Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796762322;
	b=AUXdQ8zPe7xfx5rMlkpoiUfAHJd3fEktSIuHnaV8y8X0SKPHPaCBaEBUV9j+SmTW+eL4
	 HUIRVF4mLT2kIwZHEAdrA+UbGB5/xDqce/RnrR5gESXi6EdbbfeiLYMee37lh8YY0BIOO
	 35Wv5k82bgNAwlykQpea+CT6gU9tvho8l9FoJ+LPE+Nwrds1xyR5v51ZxUyc4DwYYfmR+
	 9J73HfV5JgGvffHl4T+18sRr8JQTFSu5villumw7AFhZiio4xy4Xk44EIzb2sZMWQR5jd
	 gcAzBfxCtTRQ7KoYPvJhSSmwv3rl3+/JSsWONRGaGJIJY1wYX0VxPTWSjVfrfbCz+OA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796762322;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=CGncVnK/ePoxA+MM59zHbDV5IuWlhVEX8Bv4tqSSYXQ=;
	b=D2x70l+nlA2u7u4wCKaaMPexPDOIE6iSyUKyC3FbOqheQRUrfao/fjdE6dqqzoCniADT
	 Ok5oNRZxPFM90gJttdCVHitMejlFa/DjdoCkpXlQMj7awnN+g1pAHl3ixQy6BCod0BHvI
	 FWmNLMo3vIjCZ9gI0siqtUs4nbOPB3rkpwWmjw+iFT/SbhhZfb8gWfFZYdFTkvAOeJ6P2
	 WTmvo6omoNC6aVuSnh36a4kr7L6fLQrPmJlUeyqjY2+v8K8PAhsQzFbP/N/x6nPhv0dYA
	 9Pp5Vmpf1RqNoWjk8WKEWDGH+ZMXnTEv4gkda9V98sOMP150+QdBq9rokIuEdLT/nWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fmoFNSt9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB0BD606A689
	for <linux-rdma@vger.kernel.org>; Tue,  8 Dec 2026 20:38:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fmoFNSt9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A800B1F00A07;
	Tue,  8 Dec 2026 20:38:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796762321;
	bh=CGncVnK/ePoxA+MM59zHbDV5IuWlhVEX8Bv4tqSSYXQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=fmoFNSt9fnxE5xn3RtT2jADPhFHzcIaMmm+58CZTy/V47GKwfgmUjX0BLwyw8SLNX
	 Tz6llbkd7cZJgmccKzyLJG+TkdtokO5CUj2HBtGvsrJo+sw5kpJ4oYpBqjVHmMF2lp
	 dYo39hFQypPKUfy3I8FQLll/xKlu2miTUaMSxrEjqDLIEfGKFENcTqTzH9NDKFsnTm
	 uuZVK5lUk/HOdy2QMvuLVM9N5V1O3It+lMz5PlrSwcQpH9vFZcMLgWgn4C4BeQhiQh
	 a1mOErQS4faIQNNqC1Q0pcwZLZZfYvBPWWiHM+d8JvpxUynj16Etkq3ru8OXhIZGHX
	 kFNC1jwgvklJQ==
Message-ID: <sashiko-outbox-257436@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next V5 5/7] selftests: drv-net: psp: Extract shared
 helpers into psp_lib.py
Reply-To: sashiko-reviews@lists.linux.dev
To: "Tariq Toukan" <tariqt@nvidia.com>
Cc: linux-rdma@vger.kernel.org
In-Reply-To: <20261207203614.1309090-6-tariqt@nvidia.com>
References: <20261207203614.1309090-1-tariqt@nvidia.com>
 <20261207203614.1309090-6-tariqt@nvidia.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Tue, 08 Dec 2026 20:38:41 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] selftests: drv-net: psp: unupdated calls to removed helpers
  cause NameError
- [Low] selftests: drv-net: psp: unused require_version() import and
  duplicate check
--

commit a7105562f55354894be5a9bdd129aa81c5d03701
Author: Cosmin Ratiu <cratiu@nvidia.com>

selftests: drv-net: psp: Extract shared helpers into psp_lib.py

This commit extracts init_psp_dev(), make_lo_conn(), and require_version()
into a new psp_lib.py helper module and updates psp.py to import them.

> diff --git a/tools/testing/selftests/drivers/net/psp.py b/tools/testing/s=
elftests/drivers/net/psp.py
> index 67577f722b3b8..da0e697e08cb5 100755
> --- a/tools/testing/selftests/drivers/net/psp.py
> +++ b/tools/testing/selftests/drivers/net/psp.py
> @@ -11,7 +11,7 @@ import struct
>  import termios
>  import time
> =20
> -from contextlib import contextmanager
> +from psp_lib import init_psp_dev, make_lo_conn, require_version
> =20
>  from lib.py import defer
>  from lib.py import ksft_run, ksft_exit, ksft_pr

[Severity: Low]
Is require_version unused in psp.py?

_establish_psp_conn() still contains the inline copy of the version check
instead of calling require_version(cfg, version).  psp.py also retains its
own _require_version() helper and another inline version check in
_data_basic_send_netkit_psp_assoc().

[ ... ]

> @@ -64,17 +64,6 @@ def _make_psp_conn(cfg, version=3D0, ipver=3DNone):
>      return s
> =20
> =20
> -@contextmanager
> -def _make_lo_conn():
> -    # After tx-assoc, the client's egress is dropped, since lo has no
> -    # psp_dev, so its FIN never reaches the server. Closing the server
> -    # resets the unaccepted child, and the client accepts the cleartext
> -    # RST because it hasn't received any PSP traffic yet.
> -    with socket.create_server(("localhost", 0)) as srv, \
> -         socket.create_connection(srv.getsockname()[:2]) as s:
> -        yield s
> -
> -
>  def _close_conn(cfg, s):
>      _send_with_ack(cfg, b'data close\0')
>      s.close()

[ ... ]

> @@ -203,34 +192,13 @@ def _get_stat(cfg, key):
>  # Test case boiler plate
>  #
> =20
> -def _init_psp_dev(cfg, use_psp_ifindex=3DFalse):
> -    if not hasattr(cfg, 'psp_dev_id'):
> -        # Figure out which local device we are testing against
> -        # For NetDrvContEnv: use psp_ifindex instead of ifindex
> -        target_ifindex =3D cfg.psp_ifindex if use_psp_ifindex else cfg.i=
findex
> -        for dev in cfg.pspnl.dev_get({}, dump=3DTrue):
> -            if dev['ifindex'] =3D=3D target_ifindex:
> -                cfg.psp_info =3D dev
> -                cfg.psp_dev_id =3D cfg.psp_info['id']
> -                break
> -        else:
> -            raise KsftSkipEx("No PSP devices found")
> -
> -    # Enable PSP if necessary
> -    cap =3D cfg.psp_info['psp-versions-cap']
> -    ena =3D cfg.psp_info['psp-versions-ena']
> -    if cap !=3D ena:
> -        cfg.pspnl.dev_set({'id': cfg.psp_dev_id, 'psp-versions-ena': cap=
})
> -        defer(cfg.pspnl.dev_set, {'id': cfg.psp_dev_id,
> -                                  'psp-versions-ena': ena })
> -
>  #
>  # Test cases
>  #

[Severity: Medium]
Do several test functions in psp.py still call the removed _init_psp_dev()
and _make_lo_conn() helpers?

_data_basic_send(), rekey_rx_incomplete(), rekey_tx_incomplete(),
rekey_rx_version_mismatch(), rekey_tx_version_mismatch(),
rekey_rx_basic(), rekey_tx_basic(), and rekey_both_sides() still call
_init_psp_dev(cfg).

rekey_rx_incomplete() and rekey_tx_incomplete() also still call
_make_lo_conn().  Running psp.py fails these tests with NameError.

The docstring of _establish_psp_conn() also still references
_init_psp_dev().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207203614.1309=
090-1-tariqt@nvidia.com?part=3D5
