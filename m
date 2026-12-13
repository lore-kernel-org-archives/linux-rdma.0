Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797179121;
	b=znx78ZXNMRiwfTIoCHSsYnnuoPzXyeJuBjLsI1XM7hM+PP3OVAyiTW2JQD1tgXeEYzCU
	 wfT0tOFtUe6LdO+HJWw6B/dD4kKjy6auOG5kp1KH9B0k/NWPvwRG2gTPU69hTaY7b3MjH
	 DiwqeJTE1y8kE+qPgxGmxiuS+YXnLKyrTs19F6iqNiArtQ2iLSw+51AtF5NYUMM2PEmq8
	 mMHQthXM2Bbt54tssEnT8AOJH7erWvDOlyRZuzSCg05Gtwnm4NNLEGjtd5xuKYK4f0J3a
	 2rd1ANGdT4gjzXdOC7pODmK9QZP5vXLEkzYn+G1Iu290eL3l7VTcGCXAkdOEzl6iURw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797179121;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=zJduPLMilnBeGbhgKwlvhw8sOtZvEUjpqRcLXTIHWrI=;
	b=TxbBzRbpAHRuEoYh2uaMyT8rLas3sYsVvDzIOc6J00dAVw2HRIgTFSQnRWIV3ix3D9pV
	 qczqqjdl0b/ro7USEube0ZaJtQUxLX+Y/5Ww5Xz1pWO5+BXcNbp+1u1ZLMtCS1QVe2cyR
	 7efmUhRC4VyI5dr+4nXmQc7mcnNzAUxxY6gxKRKHIPNdS7zk+7Uw7Vc5NawZvqnhGbhEj
	 FPC9LywAhX4T10tt8gh63Rjl4NmOuoajPulQ+YUQCSdpxUB+LqKlr7glk8xz8bEXswL5a
	 nTSnwdgNSXlRO3qdRUYh/vsAYjcbVy5OeeiC8VOSs5s604jpIO3qhf76BEoQmygUCtg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=awSWWG6M;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D357F606A331;
	Sun, 13 Dec 2026 16:25:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=awSWWG6M
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8F2CA1F01562;
	Sun, 13 Dec 2026 16:25:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797179121;
	bh=zJduPLMilnBeGbhgKwlvhw8sOtZvEUjpqRcLXTIHWrI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=awSWWG6MCNZZSTVEqY4P9F5OG8VkDLuMoAkRSshiARwTMW8QoDIL7Xi+9Snqs7Rrc
	 QYlE3rYk5gwiwP5zU1JVuJ2tLgrt+YnHtYrjOrJRFadEYIaxXAuk+MA+m8oQ41OAQV
	 1pyZfxRH3DqZVV3L/s4OuaIBIz8Zopkr/+fKl+x5pVsET5R5bRt16PUL3ZbEVXC9gc
	 VKjzN7C9d136c1lXgeYEVvKWyJrJRlTREpyHBTz9mc8y/zzzHF/fohMiAlVGn3q3gz
	 jUPXm0T4vNJrvg+pedRKGinwYYM6HOqDy5CQV7KUpqnHnzwkQAHxWt0wjA5rX8egRG
	 hEZuhTQ/kbREQ==
Message-ID: <sashiko-outbox-266956@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next v7 3/3] selftests: net: check TCP IP IDs across
 tunnels after GRO and GSO
Reply-To: sashiko-reviews@lists.linux.dev
To: "Julius Bairaktaris" <julius@bairaktaris.de>
Cc: linux-rdma@vger.kernel.org, bpf@vger.kernel.org
In-Reply-To: <20261212162501.3576906-4-julius@bairaktaris.de>
References: <20261212162501.3576906-1-julius@bairaktaris.de>
 <20261212162501.3576906-4-julius@bairaktaris.de>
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
Date: Sun, 13 Dec 2026 16:25:21 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] selftests: net: do_rx() treats poll() errors including EINTR as
  timeouts
- [Low] selftests: net: tcp_fixedid.sh EXIT trap removes uninitialized
  RESULT
--

commit fb03c069e37be0a11bfc5c246a7e78f49e4e68d2
Author: Julius Bairaktaris <julius@bairaktaris.de>

selftests: net: check TCP IP IDs across tunnels after GRO and GSO

This commit adds a networking selftest (tcp_fixedid.c and tcp_fixedid.sh)
that verifies IPv4 ID handling for GRO-merged TCP streams segmented in
software across IPIP, GRE, VXLAN, 6in4, and netdevsim-offloaded ESP paths.

> diff --git a/tools/testing/selftests/net/tcp_fixedid.c b/tools/testing/se=
lftests/net/tcp_fixedid.c
> new file mode 100644
> index 0000000000000..d674dbd2e3647
> --- /dev/null
> +++ b/tools/testing/selftests/net/tcp_fixedid.c

[ ... ]

> +static int do_rx(int fd)
> +{

[ ... ]

> +		if (!(__atomic_load_n(&h->tp_status, __ATOMIC_ACQUIRE) &
> +		      TP_STATUS_USER)) {
> +			/* wait longer for the first segment than later */
> +			if (poll(&pfd, 1, frames ? wait_ms : 10 * wait_ms) <=3D 0)
> +				break;
> +			/* the device went away (ENETDOWN) */
> +			if (pfd.revents & (POLLERR | POLLHUP | POLLNVAL))
> +				error(1, 0, "poll: socket error");
> +			continue;
> +		}

[Severity: Low]
Should this handle poll() returning -1 separately from a 0 timeout?

If poll() is interrupted by a signal (EINTR), breaking out of the loop
ends packet capture early and exits 0 with partial counts instead of
retrying.  Any other poll() failure is likewise turned into a silent
timeout rather than reporting errno via error(1, errno, "poll").

> diff --git a/tools/testing/selftests/net/tcp_fixedid.sh b/tools/testing/s=
elftests/net/tcp_fixedid.sh
> new file mode 100755
> index 0000000000000..b6cb0196c0469
> --- /dev/null
> +++ b/tools/testing/selftests/net/tcp_fixedid.sh

[ ... ]

> +cleanup() {
> +	nsim_del
> +	cleanup_all_ns
> +	rm -f "$RESULT"
> +}
> +
> +trap cleanup EXIT

[ ... ]

> +require_command ethtool
> +require_command tc
> +check_gen_prog "$TX"
> +
> +RESULT=3D$(mktemp)

[Severity: Low]
Can cleanup() unlink an unrelated file if RESULT is set in the caller's
environment?

require_command() and check_gen_prog() exit directly when a prerequisite
is missing, which triggers the EXIT trap before RESULT=3D$(mktemp) runs.
Initializing RESULT=3D"" before installing the trap avoids removing an
inherited path.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261212162501.3576=
906-1-julius@bairaktaris.de?part=3D3
