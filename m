Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797829817;
	b=21RFoSoJo9t0eqprqCpiuUf4NSiMIihQ3gpqfnYiKxFvYvz0uF3ZCc0Tv1kn3B410CE+
	 qXSVMV1ko9SO9pS64iTAGcdfHFPKZThSVVexrka2X30O/uZgBgr972uIRGaV9DI0KkgzK
	 GeBaU6Okr2SVwR+I1IfmksidwLVH9s/RRy7S9jvFfZyL+NMQPsAlbRJUd1fp4iKAQ7JRl
	 aT/m3oAQ0xw2dUYffC6eOFMs93kVLZzDgZhRJvQyftVwdY7OhbZle830RmnZ07xonj3nm
	 OgGVq0R9dbLAWTgHY8ftfHpbNazLCK1lHfLZ9dMXt1S+amD1/RS2y8McZGR+Yui1qgQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797829817;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=oj2zs7YpNjut+Fle9NDI2/nVbuq1xcuWOh/20pAlrQ0=;
	b=XE4qJso7paNoHtzZ0/t1lF9YqH7NOkQWGqQfD2GQWbIduEB+yMWxqQUw1NJzr/yJLj3d
	 Tp9UODqgG/Kg6tDcJiVC9L6WfSpfTQ/wQWeVMXpWSyLYcqSWZtaoc7CsHEa373TFFge0Y
	 6/a1uLIC4guFH9zBv4WfUhs5hUFlpskyVSCoEKb1J1bBcuBcQ64dUlsajWH/vH/55vGiC
	 PX64nR9op4pqM12w+5WTrW0nwhVNlwriRHlosA5hAll6AnanMasanaA+KTexeXlXrNc7d
	 Udp507afWuKxR9ricHYMbbRjWXitMv6FJFlANCpvjdb9wcT8TnRSkKViZhWmUnnpC2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Kqoji5Z5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C315606A31A;
	Mon, 21 Dec 2026 05:10:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Kqoji5Z5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EF69F1F000D9;
	Mon, 21 Dec 2026 05:10:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797829817;
	bh=oj2zs7YpNjut+Fle9NDI2/nVbuq1xcuWOh/20pAlrQ0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Kqoji5Z5sQAi7w/1R3utrpyzZeML7muktmrEq2ywFyUe9iJIrL6nSKhn83Jgld8Yb
	 CPLqf4+VKsZrXAytbnKDIiaMXDjNA6CQd3l1mVFEj1bEMylW4fI2MhQtCqSJG3ihNS
	 xrtXV8oZ/un4WqUV8kZdNnH+ftpBY4s57W0xZ4TuzamcRJ+6wiTaBrtMKlQv1Bn98M
	 xHlYmeenyAF3H4aoMEJP0JO5wwS0LtbQ/MRoT0gG289GHza/STU0hj1oJyD0KADpwY
	 nY2Ke+QY5w71NXTNVixsUpBZVugCpr/aa+TGtp6N8H99FopmNLZzA4KUJHCwuHJ38f
	 lCVJkKm7tobfw==
From: netdev-bot+sinfo@kernel.org
To: wangyang <wangyang25@otcaix.iscas.ac.cn>
Cc: Allison Henderson <achender@kernel.org>, linux-rdma@vger.kernel.org,
 rds-devel@oss.oracle.com, netdev@vger.kernel.org
Subject: Re: [PATCH] RDS: IB: add smp_mb() before waitqueue_active() in
 rds_ib_flush_mr_pool()
Date: Mon, 21 Dec 2026 05:10:16 +0000
Message-ID: <179782981652.382735.6259812636122740503@kernel.org>
In-Reply-To: <179782946960.3834726.17565211227001155962@otcaix.iscas.ac.cn>
References: <179782946960.3834726.17565211227001155962@otcaix.iscas.ac.cn>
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

 - Whether the issue was actually triggered, or is only theoretical
   (e.g. found by LLM and not proven at runtime). If it was triggered
   please include the symptoms, like the stack trace or kernel messages.

Please do not repost the series just to address the above. Instead,
reply to this email with the missing information, so that reviewers
can take it into account.

*IMPORTANT*: If you do repost (for other reasons) - please include
the relevant info in the cover letter or commit messages.
-- 
The evaluation is done by an LLM so it may be wrong, if you think
that is the case please reply and explain.
