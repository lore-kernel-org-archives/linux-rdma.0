Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796487015;
	b=39ElNg43AWZkz+cTkp7zDJTifPO99yQaJpIIGDpphmbpR2iiFnNDqypiRQPtuwgWuqpY
	 ufMBaNbw9v8pWhfdA+Wu8vLQDmNmwN3gYhKULkZo+YOD1qPWPYAELtbLk7IVFYxwiAhLu
	 Wf/aiFFg9+ZHE+ykV+z7e9AGZ/GngAoRWBwgbuXDNiHOaAsdcBPu5QqjWkU3KkIn7cea2
	 LgFCvnvwpeETAull5y9lm9fw00B4xbiYlZHy/bLjFZ44N5gau9wZf4ytI7gY8gtcPoOpq
	 tsOMKEBlMYQpdv9LOi/hr9lOwXElSC7jFSXCbuQydZe4QbEGQymm9K7IJiPM+S51u9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796487015;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=h6i/5Dp/HXNVMtNH9tKu0oPxE3a9+Im63LcuR0hZ24E=;
	b=48My3biTpbPTpRdZCFofaEYPdYipoU5rbhZcK5vkA3AtZ0BHuBFyIbjfiFdtEIYbJLwz
	 qI8RQqO1TK55AEkv7WrLu7zgEQYdtEBqZ/YRRf3LkRUtu160H993HN10R76VJ41CvsRG0
	 LrQCIlqdzHOs9t3op4yuJuJj1+++yVWQ48iTpBglTeM21q0oafZj7ArQ0w0Ne+aa6oYpx
	 RLzPb/yJUt+BUVkGC5hDDf0/dVBbi5OtiD6GQMkIhzRzI6ABZSTzmc3WADQbhuKVBWW5S
	 GMHWCJaRdsjWO7J9QYELlrxMNUoYPCosagVSy96dQNLl0CJL05qdKi8Wbme1tR5Fthg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HjFWXz+I;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69DC1606A33B
	for <linux-rdma@vger.kernel.org>; Sat,  5 Dec 2026 16:10:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HjFWXz+I
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3389A1F00A12;
	Sat,  5 Dec 2026 16:10:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796487015;
	bh=h6i/5Dp/HXNVMtNH9tKu0oPxE3a9+Im63LcuR0hZ24E=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=HjFWXz+IyFwrFKI5DAYiKOvUnV5jtkg3nBbU7OJ4Gihch0vzu71oQTLOfDCf0BeEK
	 /Aj2IwkfkZiOxkBlaUT1ly0K6j3g0D+Vrnta3LWaZuZ5DxFTj7CFI0GtdymCsuodY4
	 sIHGISdHpAdTN7Bo3i+JzSfWntWyxCGGmFJcZjfhnELjOutdIC9GNVgDGZUY1bN//T
	 +zdl/zuPA9DOcilqSpFS2o+h3ijhv71a/i1BFu4/JCUBzYE5bumw1cmaNQJ0Zr5OEq
	 PxnyaiJIj56iTACDlSsVAEDY0LX1Z0bx3yijW5QDMYiseZ4kXKzbVYz3gqhO9oIWo3
	 +3KY0PvT5EvNQ==
Message-ID: <sashiko-outbox-251738@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RDMA v2 00/13] Add BNG_RE control path verbs
Reply-To: sashiko-reviews@lists.linux.dev
To: "Siva Reddy Kallam" <siva.kallam@broadcom.com>
Cc: linux-rdma@vger.kernel.org
In-Reply-To: <20261204155249.1002019-1-siva.kallam@broadcom.com>
References: <20261204155249.1002019-1-siva.kallam@broadcom.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sat, 05 Dec 2026 16:10:14 +0000
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list

Sashiko has finished reviewing this 13-patch series:

- Patch 1: no issues found.
- Patch 2 ("RDMA/bng_re: Add MPC, XID management, doorbell infra..."):
  25 potential issues (2 High, 10 Medium, 13 Low)
- Patch 3 ("RDMA/bng_re: Add support verbs"): 5 potential issues (1
  Medium, 4 Low)
- Patch 4 ("RDMA/bng_re: Add ucontext/mmap verbs"): 5 potential issues
  (4 Medium, 1 Low)
- Patch 5 ("RDMA/bng_re: Add GID verbs"): 2 potential issues (2 Medium)
- Patch 6 ("RDMA/bng_re: Add PD verbs"): 2 potential issues (2 Medium)
- Patch 7 ("RDMA/bng_re: Add MR verbs"): 7 potential issues (5 Medium, 2
  Low)
- Patch 8 ("RDMA/bng_re: Add CQ verbs"): 13 potential issues (1
  Critical, 3 High, 5 Medium, 4 Low)
- Patch 9 ("RDMA/bng_re: Add SRQ verbs"): 9 potential issues (3 High, 5
  Medium, 1 Low)
- Patch 10 ("RDMA/bng_re: Add Stats verbs"): 4 potential issues (2
  Medium, 2 Low)
- Patch 11 ("RDMA/bng_re: Add AH verbs"): 6 potential issues (1 High, 4
  Medium, 1 Low)
- Patch 12 ("RDMA/bng_re: Add QP verbs"): 25 potential issues (6 High,
  15 Medium, 4 Low)
- Patch 13 ("RDMA/bng_re: Register with ib-core"): 4 potential issues (1
  High, 2 Medium, 1 Low)

Detailed reviews have been sent as separate replies to patches 2-13.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261204155249.1002=
019-1-siva.kallam@broadcom.com
