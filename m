Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797924061;
	b=Esp6pwTqXWYkCrcPvP16NiYYlw5qbrWA+2oGNOU1OXH24aKv48isOxdXCEkRrqs+Lwxe
	 Uvzar/M37KReHvnHIpO3U7K2a0DfHxDjcBoYFPCh6EqqPTfjp4H8ylIm1nR0aZW3I/gKY
	 vnzbYZCoCtnvScWpRw72qQZzZrw8kWasVseOstQlKuARGaSPTcZh8NepqNKHePK3mPSuY
	 jeexW+d04TSe3D1oHNHSHIpteQU1IPgZzXF3aWkwUQxN8cKOhpNST0nNu33/t2U/Y5Xq1
	 QYmfUTBvwIqpMbxfJHDcjKAT5TpZghkUkEJW8Rc709YUdwv5CrwLUHsTKti+K91oGJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797924061;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=9pYXq+1Oe32rXgCfw62ZhTobApn8vmovRxdOMhbP5lQ=;
	b=MHPySG00QKE1wwfK/p5V8N6y1GKdB8S0UdwpJuF0/DoHt0tZKQK0lP7uN+kYLMPFa/jJ
	 lkDpKMWIeYCfGtz547+wH9M/2SLCBWxxhR9W8CpiXtEJxav6Aqn+joyX1ngXhmOdcHl7M
	 fVCro1aS/fileT/5Kl8jOPsiofTK/+h/MBlXYhOpUuEkzzMXq+I3gqOSIGPTjfkpv054y
	 9+VfwVLMNyaMB3GwSodPBRMV9Ol5zvtK6mLGVjBZJGTK/SwpLWdajX4tLySWO+8eFjGNb
	 V9gLMug8Cb4bCYWwbSQ2VG2lJgttz/uJ8DsmHxU05qyg/RO2Vx3v3TSBdbg2cXxkugQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Dq5pR6zT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06018606A333;
	Tue, 22 Dec 2026 07:21:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Dq5pR6zT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7FF461F000D9;
	Tue, 22 Dec 2026 07:21:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797924060;
	bh=9pYXq+1Oe32rXgCfw62ZhTobApn8vmovRxdOMhbP5lQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Dq5pR6zTsGF8WlV/iczJaKONxqmNAjfMYWg1fnxsDjjeokKrXRw1mTYm/QHC/o3iy
	 wvx0YKHBasSCey/lnh5TKJQGNcGYqzWIryaEOgNznpGwvts2WwsTp4vDK6xT0SWwMo
	 Pp9/yAXwo8HkjcWhb7ti8WZkVs9OHseVx06QbvhTR3pDsELEVbLr83/9CXpVvM6XMv
	 vLFzgzzNnIR24DiK0SBfxoygmg+K6Zph3MelnfXl6pER0f3EMSpqfYe5yYTEOIKgfx
	 v8tBpU5mQfnqvJz/XiZaViQPi+NOsPWojG3Tnwp3HRWyJbyFNih4SDcjXajChDbYuf
	 Kr0zdbTAcoXVg==
Message-ID: <sashiko-outbox-283921@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next v2] net/smc: validate smc_diag_req length
 before reading diag_ext
Reply-To: sashiko-reviews@lists.linux.dev
To: "Mahanta Jambigi" <mjambigi@linux.ibm.com>
Cc: linux-rdma@vger.kernel.org, linux-s390@vger.kernel.org, "Heiko Carstens" <hca@linux.ibm.com>, "Vasily
 Gorbik" <gor@linux.ibm.com>, "Alexander Gordeev" <agordeev@linux.ibm.com>, "Christian
 Borntraeger" <borntraeger@linux.ibm.com>
In-Reply-To: <20261221072034.55411-2-mjambigi@linux.ibm.com>
References: <20261221072034.55411-2-mjambigi@linux.ibm.com>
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
Date: Tue, 22 Dec 2026 07:21:00 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] net/smc: commit message omits netdev bug-fix discovery and
  testing details
--

commit 9e1facd02bc76eec79c5dc4d744bb557f4928cb7
Author: Mahanta Jambigi <mjambigi@linux.ibm.com>

> net/smc: validate smc_diag_req length before reading diag_ext
>
> __sock_diag_cmd() only validates nlmsg_len against sizeof(struct
> sock_diag_req), so smc_diag_handler_dump() starts a dump for a request
> that does not carry diag_ext. The dump path then reads req->diag_ext
> from uninitialised skb tailroom.
>
> Take the request with nlmsg_payload() in smc_diag_dump(), which returns
> NULL when the message is too short, and pass the checked pointer down to
> __smc_diag_dump() instead of re-deriving it with nlmsg_data().
>
> Fixes: f16a7dd5cf27 ("smc: netlink interface for SMC sockets")
> Signed-off-by: Mahanta Jambigi <mjambigi@linux.ibm.com>

[Severity: Low]
As reported by netdev-bot+sinfo@kernel.org on v1 [1], this bug-fix commit
message omits how the issue was discovered, whether it was triggered at
runtime, and how the fix was tested, as required by
Documentation/process/maintainer-netdev.rst.

In the v1 discussion, this was described as a theoretical issue found via
LLM-assisted code review and static analysis rather than triggered at
runtime.  Could those discovery, validation, and testing details be added
to the commit message?

[1] https://lore.kernel.org/r/179517500688.3291.13559881517966104725@kernel=
.org

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221072034.5541=
1-2-mjambigi@linux.ibm.com?part=3D1
