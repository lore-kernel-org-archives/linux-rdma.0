Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797837941;
	b=K9Mu5AvLHhLH7GJtUvdlOhyMs1DV8/eFMcHW9WwsQCgQVFPHOYuXydtCJDmfXvt0ACUF
	 hVMGAJ6oBtkpnn2Cm0iwa486rOpe6F6ukFicVMcHitjUYnujlIrAFoLxFz6l7izeBQQOl
	 MYa0otu4lwTIdh9u6KNvjU7Wd9smH/Kzugbm2a1XLpfMKOIVnkFW5m5PghLbZE/2DxJHr
	 q4GlwzioBGzeJ+hxLjxIhWDTkS+pvtc2mYkUDThkrPt0aqSQcoM2thMg18xKKJRpC5757
	 HR2TSt0UWlMKNP3C2wBQZBIYIv0zwFHkmhdk6LB71TTf2E8tPC3WsCNJQaN1IDmZjUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797837941;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=oj2zs7YpNjut+Fle9NDI2/nVbuq1xcuWOh/20pAlrQ0=;
	b=tz6hhwyZnJB+0keeE2uFYI4DIW+EyCR4Z5Kim3R6io9teVgOqmk+mFqZIfNQAEvveL7L
	 BPXX/jOJuyYojVF0RQj8uGKeKkz3/YTLYTTvwPY/UHod3VPd8Des0s5UcqR8JZn1ZsJ4k
	 1sKiyMMDYa5zHywlMPHM9eY/b/fuejEpNRs1kHRxHv1zWZukAKuqX81DMrTI7yrJnEsHe
	 E32SfxxFVnl9K5xUOyxo2KzTCuEfqmRtshQtAurPgna5d917nBPCllr/6Ct2w96v5JZ5v
	 8J4zLBhgomiP7A/16a29ZY4/0qgX++NZNBRqbrUKSo14ctVuP+UZciqr11sn3GgZewg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="ZdXmfC/Q";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94058606A31A;
	Mon, 21 Dec 2026 07:25:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZdXmfC/Q
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3D29C1F000D9;
	Mon, 21 Dec 2026 07:25:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797837941;
	bh=oj2zs7YpNjut+Fle9NDI2/nVbuq1xcuWOh/20pAlrQ0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ZdXmfC/Q1rK4O0l60VKGLSwY2G3uZlCOTCghXOZhIxXQ6QS+lHbQCoCQAyzXTKZoL
	 Er4mf8/HRzn9Rrfk7ohzqn0c4MhaJJ/7bosIVJdNSqGeimWQ3VMqy3UOEEd5t9ntPO
	 xjp2yfUfGd1TmIH656lKrgvECRxeGPhEj1Zu0xbGadbbokwk8CvdH5B8YLLMUcVgCe
	 tuZ9r+dzcqKIRrMor0CnaNAhWQQxqAYjyUxJGsyoSOMMiJb8b3pmxU0BmEMuNs7X4Z
	 fU8ZHj/YPDfkOS9ydEWyD4YeUMEKgGhNZVeqZ0axRApkkIj9iJrZoBmB/osK6NfhVl
	 mFpU8jO/6R9dQ==
From: netdev-bot+sinfo@kernel.org
To: Mahanta Jambigi <mjambigi@linux.ibm.com>
Cc: "D. Wythe" <alibuda@linux.alibaba.com>,
 Dust Li <dust.li@linux.alibaba.com>, Sidraya Jayagond <sidraya@linux.ibm.com>,
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Willem de Bruijn <willemb@google.com>, Tony Lu <tonylu@linux.alibaba.com>,
 Wen Gu <guwen@linux.alibaba.com>, Simon Horman <horms@kernel.org>,
 Ursula Braun <ubraun@linux.vnet.ibm.com>, linux-rdma@vger.kernel.org,
 linux-s390@vger.kernel.org, netdev@vger.kernel.org, hidayath@linux.ibm.com,
 pasic@linux.ibm.com
Subject: Re: [PATCH net-next v2] net/smc: validate smc_diag_req length before
 reading diag_ext
Date: Mon, 21 Dec 2026 07:25:39 +0000
Message-ID: <179783793976.382735.8575654780486756271@kernel.org>
In-Reply-To: <20261221072034.55411-2-mjambigi@linux.ibm.com>
References: <20261221072034.55411-2-mjambigi@linux.ibm.com>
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
