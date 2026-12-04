Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796377775;
	b=KYnFnRr4VwAO37kG3AwUWqkcBwdVccUuwqvdjkuOIhncRyHWGvRf3SHIVrEMMLdzbVTt
	 7Ab8Y0ZvDJNGge5zfulF2bpk4GIxBL2zp09moaiv4O+rYWhdBzRe7TjWMSA+lDuu3GS6u
	 kRIOWJdekxk9rcqAiCNQpsN1JivnkLxfvHeIe1kBoWtSL4LyRqz52AhkmROMRXpy4ZwqY
	 qku3/KTKfteW0dNPb55n2SmVc3jA6tdbn7S//hokde5Uekv/nrn83i+c1uU/hIjb11Ar6
	 4tm8wNULmC9O7PV7MFgvDo6mhnZpPS7eeWZci5emXXP0BdcJNA1XZCce+OIKo5M5/nw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796377775;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=XYYvzfX7DQ+bCepMwTMy2CBFNA/+XCvpTPybZgRdZMo=;
	b=Ak9MEZ2GECWzRJJf0wVV56gAXU06VfPYsO2OknMlR49p1oqPqhqKIQwSwH/BVR3Vfj45
	 K5owKwDiWPPJmyeoLSzZ8kRNYVUhohmaG3tsvL1PsuDSP3RiUrxTUxLgfrWETrq2AoLTO
	 35hIlE6y+DuSQK0D6ehB5sje/M+U6IG1g1DL/vuKBcZ6Df1aGXwuoHcb7iHTXvhkP27n+
	 EoEr+vczWsMjxQCIvbSLGySiQRJCcGtNsK1C46AR2a7oyCKWwoJMFUXLz3qVnPZqiw1aQ
	 PxfZOzXUiuRvHQqU05NqqppAU+W3Ecb1/XZBSec639Zc584m1QyEoVBk+akOSvCHPuA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fLllmhFl;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2096606A33A;
	Fri,  4 Dec 2026 09:49:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fLllmhFl
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 65AEE1F000CE;
	Fri,  4 Dec 2026 09:49:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796377774;
	bh=XYYvzfX7DQ+bCepMwTMy2CBFNA/+XCvpTPybZgRdZMo=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=fLllmhFlSFhOzKPDrymvDk0ULekQlNHNzIuC5GYE7rvn46YlzuZGnoW5lK/AoeyJP
	 oZEPg44jzpyFjwwuMIu6kUbCNjjIjILXtgtPv4Ilvntn4khgkJnLY51evetixEwhRk
	 yOUU1cycRaY1w7vLZnZiSPPnjdY9QQpwHZUmyQrsA7UoO0oCkxhILN4A9mm2TAdmtB
	 PgLeG5cqd4v2SgpT/fjXgF/8y2rD7Esw8NqXv2W15wmdIbeRXK+IFntsbs4U+l/mx3
	 KFTd/eAUtP6M4Wf4iMXfm0xkC+9nT5hzlc4VR0FbY7cr1T0l+myLEt2rnGFXkkzJ9h
	 rpDgthFN8uOxQ==
Subject: Re: [PATCH net v3 7/7] net/smc: skip the urgent byte when it is the
 next unread byte
From: netdev-bot+sashiko@kernel.org
To: hexlabsecurity@proton.me
Cc: edumazet@kernel.org, pabeni@redhat.com, davem@davemloft.net,
 kuba@kernel.org, mjambigi@linux.ibm.com, sidraya@linux.ibm.com,
 alibuda@linux.alibaba.com, willemb@google.com, dust.li@linux.alibaba.com,
 guwen@linux.alibaba.com, guangguan.wang@linux.alibaba.com,
 tonylu@linux.alibaba.com, ubraun@linux.ibm.com, linux-rdma@vger.kernel.org,
 linux-s390@vger.kernel.org, hidayath@linux.ibm.com, horms@kernel.org,
 wenjia@linux.ibm.com, linux-kernel@vger.kernel.org, raspl@linux.ibm.com,
 netdev@vger.kernel.org
Date: Fri, 04 Dec 2026 09:49:32 +0000
Message-ID: <179637777294.3146.2610356583355852527@kernel.org>
In-Reply-To: <20261203-b4-disp-ba1ad55e-v3-7-6834ff90c5d0@proton.me>
References: <20261203-b4-disp-ba1ad55e-v3-7-6834ff90c5d0@proton.me>
X-sashiko-severity: Low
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

Thank you for your contribution! Sashiko AI review found more severe
issue(s) in other patches of this series. This mail is only an FYI, in case
you want to address the nit picks below when you respin.

Low priority / nit picks for your consideration:

- [Low] The stable backport prerequisites are not stated.
- [Low] The patch changes what urg_rx_skip_pend means but leaves its
  definition comment alone.

--

net/smc: skip the urgent byte when it is the next unread byte

With this patch, smc_rx_recv_urg() sets urg_rx_skip_pend whenever the
reader has not yet passed the urgent byte. Before, it was set only when
regular data was in front of that byte. The patch also calls
smc_rx_update_consumer() for a zero-length recv(MSG_OOB), so the urgent
byte is skipped and the sender does not stall.

> Fixes: de8474eb9d50 ("net/smc: urgent data support")
> Suggested-by: Sidraya Jayagond <sidraya@linux.ibm.com>
> Cc: stable@vger.kernel.org

[Severity: Low]
Should this stable tag name the patches this one depends on?

The hunk in smc_rx_recv_urg() only applies on top of two earlier patches
in this series:

  "net/smc: update the urgent state under the socket spinlock" adds the
  valid and byte locals, the bh_lock_sock() block and the if (len > 0)
  layout that this patch rewrites.

  "net/smc: order the urgent mark across the cursor wrap rollover" adds
  the smc_curs_sdiff(...) > 1 test that this patch changes to > 0.

At the baseline, smc_curs_sdiff() does not exist anywhere in net/smc/.

The cursor wrap patch already marks its own dependencies with
"Cc: stable@vger.kernel.org # depends on 2/7 and 4/7". Could this patch
carry a similar note? Without one, anyone who backports it alone based on
the Fixes: tag will hit a context conflict and won't know which patches
to take first.

> diff --git a/net/smc/smc_rx.c b/net/smc/smc_rx.c
> index 2680b91e882b9..579ee008900ce 100644
> --- a/net/smc/smc_rx.c
> +++ b/net/smc/smc_rx.c
> @@ -342,12 +342,14 @@ static int smc_rx_recv_urg(struct smc_sock *smc, struct msghdr *msg, int len,
>  	valid = conn->urg_state == SMC_URG_VALID;
>  	if (valid) {
>  		byte = conn->urg_rx_byte;
> -		if (len > 0) {
> -			smc_curs_copy(&cons, &conn->local_tx_ctrl.cons, conn);
> -			if (smc_curs_sdiff(conn->rmb_desc->len, &cons,
> -					   &conn->urg_curs) > 1)
> -				conn->urg_rx_skip_pend = true;
> -		}
> +		/* The reader has not passed the urgent byte: have
> +		 * smc_rx_update_consumer() skip it once it is the next
> +		 * unread byte.
> +		 */
> +		smc_curs_copy(&cons, &conn->local_tx_ctrl.cons, conn);
> +		if (smc_curs_sdiff(conn->rmb_desc->len, &cons,
> +				   &conn->urg_curs) > 0)
> +			conn->urg_rx_skip_pend = true;

[Severity: Low]
This isn't a bug, but should the comment on urg_rx_skip_pend in struct
smc_connection in net/smc/smc.h be updated as well? It still reads:

	bool			urg_rx_skip_pend;
					/* indicate urgent oob data
					 * read, but previous regular
					 * data still pending
					 */

With the old > 1 test, the flag meant at least one regular byte was in
front of the urgent byte, which matched that comment.

With the new > 0 test, which no longer depends on len, the flag is also
set when sdiff == 1. In that case the urgent byte is itself the next
unread byte and no regular data is pending, for example after
recv(MSG_OOB|MSG_PEEK) at the mark.

The SIOCATMARK handling in af_smc.c checks urg_rx_skip_pend together with
sdiff == 1, and smc_rx_update_consumer() is gated on the flag. From the
smc.h text, someone could conclude that this combination cannot occur,
but after this patch it happens routinely.

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261203-b4-disp-ba1ad55e-v3-0-6834ff90c5d0%40proton.me
