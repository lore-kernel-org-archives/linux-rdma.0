Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797019160;
	b=Aq6GOA2zEgvMe1p6VYoW9geKC1VyulVM771eXXJCpMkZbR/B8uwAZ23kHI8FIK2r6oS6
	 zsmlhiXDTINKuzHgcPL9drriVufodhOMvAJHgw7U5tyNrmy+lUCPDtYdqDcImQyICYQI3
	 M0a4hJjODxdUI+1oshgGucjuGl39iRGWo97pnN6yY8+i+dpZ5CeMtqV1IdXKbSQLWgepv
	 dwlXa5idpUDUWYXOjalPls/q8ipNXUIyQqeFRbnuC3c0aD8pi9igA2P/QplOTgHu7RLTr
	 N7xm8YcedPcQv7uldoX/Uuerb6mCCWS0bB4QzXKWWusApPXXj8ZAxintMn6Orz6BfLw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797019160;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=C40sj0F5kVJg3EVNMxQ/dEhytZEHES5epbBsWM23PB8=;
	b=Qd1R/BgqoI1zzzWijkhcS64qbXWfb+fCemusfc+EJDM3w7AWdo0zsZHzVjsd238Am7T5
	 Kt1tlOfKawzfGlUSqJkeDtAldkmutlgxBspLibsB4HHrNJRJ1LzzJder8TnDS+zdG5u+Y
	 24st18o5pOHRfZ9RFFJUGMIFD14yOdq3e6T7xc7BqzVbvtdQZC/XUHLXKEVvX1m/uFazo
	 EWOspU2Ld1KGuK/SGJrdnbNrrhrbeZKYAh3wZmpUeqWASXpZi0WLy4BtCrJ05yV5HG0XC
	 Wq5k4juYHJMEm5JRb+GYxbdjI3omOHv9Edfb7NPDKGplItmSdj5Gq8D65y/PPzCWBzQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QJxQkF4k;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10228606A31A
	for <linux-rdma@vger.kernel.org>; Fri, 11 Dec 2026 19:59:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QJxQkF4k
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CC3FD1F01562;
	Fri, 11 Dec 2026 19:59:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797019159;
	bh=C40sj0F5kVJg3EVNMxQ/dEhytZEHES5epbBsWM23PB8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=QJxQkF4kQY1SeBJa7O+vuLMeqiDQOjxk+Sjx4wUeW2KbG9F44Gnq8Bcg8rMcr3x4D
	 CGymeL5/EQCJ2nB4+dmK3zeDhdM99CXyVMjF2zIzWD1AYUaABBa5ZD3Lswpd7jPR8e
	 yMzJMBd0NrqTl4OT66oFEKxmgMzxBZ61DUwjeY0RCKj1bCXsvZ2IeS50pQifXaigYe
	 JoMkPQ14//s8JFg39cdomF/uzJ/xj3dRrRGWYiWixoQkkyvuv/lPMnEuLyKVFlonDG
	 218xGgPIMJJZ+MyupDLryCPmnT1mUgaXsclhjiJfzQZ9xBYwJAyc+LgJqa0NaSyUcy
	 T9dPqNvzJ7LGw==
Message-ID: <sashiko-outbox-264482@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next V6 RESEND 5/7] selftests: drv-net: psp: Extract
 shared helpers into psp_lib.py
Reply-To: sashiko-reviews@lists.linux.dev
To: "Tariq Toukan" <tariqt@nvidia.com>
Cc: linux-rdma@vger.kernel.org
In-Reply-To: <20261210195717.2766996-6-tariqt@nvidia.com>
References: <20261210195717.2766996-1-tariqt@nvidia.com>
 <20261210195717.2766996-6-tariqt@nvidia.com>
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
Date: Fri, 11 Dec 2026 19:59:19 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] selftests: drv-net: psp: missed require_version() conversion in
  netkit test
--

commit 8fa95adb9ede4d7d5efe9aea69798244b75fd190
Author: Cosmin Ratiu <cratiu@nvidia.com>

selftests: drv-net: psp: Extract shared helpers into psp_lib.py

This commit moves init_psp_dev(), make_lo_conn(), and the PSP version
requirement check from psp.py into a new shared helper module psp_lib.py
so they can be reused by another test file.

> diff --git a/tools/testing/selftests/drivers/net/psp_lib.py b/tools/testi=
ng/selftests/drivers/net/psp_lib.py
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
> +    if not version:
> +        return
> +
> +    name =3D cfg.pspnl.consts["version"].entries_by_val[version].name
> +    if name in cfg.psp_info['psp-versions-cap']:
> +        return
> +
> +    with socket.socket(socket.AF_INET6, socket.SOCK_STREAM) as s:
> +        with ksft_raises(NlError) as cm:
> +            cfg.pspnl.rx_assoc({"version": version,
> +                                "dev-id": cfg.psp_dev_id,
> +                                "sock-fd": s.fileno()})
> +        ksft_eq(cm.exception.nl_msg.error, -errno.EOPNOTSUPP)
> +    raise KsftSkipEx("PSP version not supported", name)

[Severity: Low]
Should _data_basic_send_netkit_psp_assoc() in psp.py also be converted to
call require_version()?

tools/testing/selftests/drivers/net/psp.py:_data_basic_send_netkit_psp_asso=
c()
    _assoc_nk_guest(cfg)

    # Version 0 is required by spec, don't let it skip
    if version:
        name =3D cfg.pspnl.consts["version"].entries_by_val[version].name
        if name not in cfg.psp_info['psp-versions-cap']:
            raise KsftSkipEx("PSP version not supported", name)

_assoc_nk_guest() has already called init_psp_dev() in the host namespace
at this point, so calling require_version(cfg, version) here would avoid
duplicating the version check and also cover the -EOPNOTSUPP rx_assoc
rejection path for unsupported versions.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210195717.2766=
996-1-tariqt@nvidia.com?part=3D5
