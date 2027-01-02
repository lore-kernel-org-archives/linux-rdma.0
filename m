Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798892726;
	b=l5iZFJmG/e8W59MhCdLwWVhS3DU+Z4+ML3bPJBaeLSsaWE7PdOBNxxzI1vrRPkaWRlX3
	 obnSUbZemmson8KgMYLiaBDR7S7MQ/Twcka7Fb6OkJyQrMXID9D0X7DBw3ActLfjFveU/
	 aohFcd6Nn+mowsYR1kKxF7tp7hlHzSWgbM1e4VsM5qgqVXuMMTaTm+DWZsN2wpET5pO4F
	 W7CI647FNz8GGmDDGWg/pfr/Njin7g5+pM9Mev8LNipvF9j4Y3ilBvh/RP4k4qX+WS+Rv
	 Dkt6EDjxZYR8NE0ej9g/YSqWw73XWKlOrGv6MwQycSgwxllr+fC5U/Xt7GagK//jYxQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798892726;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=sS9FIrfW22SIhehTvpH3rdvmtslwIeEYozBr0OvaZe8=;
	b=KIjQYW1YE5jNSQNpAOCDDC4nxQUx3v7UZinS0Pg4KlMO4zW1X0JxoqNIM50LfcCTyHQY
	 HwCdvcmHwhsBSk2+bB17RxHPe2sEYkeH7OQUkiElM/lnuvLbxEu0eLWjoaq7XZ/3GQfIT
	 Lm9xTw56hj1KXmGkREum1Nr4bBucRa09/PvP49I9DcWYf/s6LFMYFt4RkcMWHDmzs9shT
	 i2iF1iTAvEFQdzXO5gdnZJADKljLB+rqGwaF2/LBYA7Sc6mTAdHixlD46ZSV83LO+JFTg
	 zcalbLXnfrKO8Fgk9JWtL7s2RnreoFPC8VExrtDNgvZCVsDqIEPb4DjzTi2GrD/o67w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FEWXqYcK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41485606A31F;
	Sat,  2 Jan 2027 12:25:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FEWXqYcK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8D8841F000C4;
	Sat,  2 Jan 2027 12:25:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798892726;
	bh=sS9FIrfW22SIhehTvpH3rdvmtslwIeEYozBr0OvaZe8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=FEWXqYcKInIYB/ciLS27eX/Csq2kGWf4AHywykVy0zGWMGvN9ujzmHAIOZMkc6hCM
	 ZdLNweLJn1qQDe3cqodTFhxFxkKxJhy+sw82/lGArlWbRfEbsm8lsNekNEJ3sReW6Z
	 ZD5Cz5GPvJumikzqXqU9P7TBU5INrlhLGfmMfndJLouHROVVUVHqJ0LHTaX2oYJSCO
	 GcL6ldhkZI57cuSYor/k51eKUo7A8xjio98J6YsrbHUlVtR85ZXo9s121M1VwQFK71
	 9UvwmeRaNzAHf2d9pBU4GtUu3+GoFTI3mhy6jcyqwNdsLfpAiRjxwd88d+XhGvakjl
	 EIXrqZBLhc+Pw==
From: netdev-bot+sinfo@kernel.org
To: Rodrigo Branco <rodrigo@kernelhacking.com>
Cc: achender@kernel.org, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, willemb@google.com, horms@kernel.org,
 netdev@vger.kernel.org, linux-rdma@vger.kernel.org, rds-devel@oss.oracle.com
Subject: Re: [PATCH net] net/rds: prevent potential spectre v1 gadget in
 rds_set_transport()
Date: Sat, 02 Jan 2027 12:25:25 +0000
Message-ID: <179889272513.3287.8971235872971691310@kernel.org>
In-Reply-To: <CAL6-1qVMrDoxYE6O2ZhofDQK4MZ3NyJNZZPb9_jRhDEBd=2TxQ@mail.gmail.com>
References: <CAL6-1qVMrDoxYE6O2ZhofDQK4MZ3NyJNZZPb9_jRhDEBd=2TxQ@mail.gmail.com>
Auto-Submitted: auto-generated
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Hi!

This is an automated message. This series looks like a fix, but its
commit messages seem to be missing some information:

 - How the issue was discovered, e.g. hit in production, hit during
   development, syzbot report, manual code inspection, LLM or static
   analysis tool scan.

Please do not repost the series just to address the above. Instead,
reply to this email with the missing information, so that reviewers
can take it into account.

*IMPORTANT*: If you do repost (for other reasons) - please include
the relevant info in the cover letter or commit messages.
-- 
The evaluation is done by an LLM so it may be wrong, if you think
that is the case please reply and explain.
