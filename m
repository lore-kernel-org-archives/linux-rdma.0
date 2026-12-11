Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796987644;
	b=snaa0JD+n9po2dp9QbE3PeNc12zlvgu4pvjXqr7pQAAvvlFMy3NgXTxLSbIqc/EDxg78
	 tUhKhpsZwo3a8iKtAHLbg1yan00OGdaAL9wV0lEbVfollvZcMmTegLuvhDjUwGln3bfGo
	 EaW++LOvWxIZhrQw0TXkhgfi6aEYuTfT9M//tqjqA7POcLThq/QdylO5RDcJjBAv3Yh26
	 8ScsoRZ05sP7CLUw+phM9FrS2dm0hn7hVQRSOR/xJlzf9OtUn2MgJ1rxsOS0ytqfAj4vm
	 D+uTnn61XZZTKZ9gn0QFAMin0ZDlBn2yd1LSfuf1xCdFW3Qr01LMkCqIx16FTKjb1NQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796987644;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=7lLn84T8fKYte14bpEKX7S8tqTBJT6XwiU1/KiUMCBo=;
	b=ySFCrqQu9JH8YsvKpF1V7quuT5WVuAhtUHCDnyoAaWZwZfvnK+dBkt8tMnc1/sljc/11
	 6MRzk4cHzhVZuJzWvzNluMSMcr4NJebQT0UbFTAzZPgJGWLkqIPOFHIg66ey60kVV8HpT
	 jZKRcY5EAOw9JxKFW9Cn4nuvKwjnQb6mC36K649zrp9URi+uBrWcw+yWDqA/vmzPTl2Kg
	 2OBBuZqa4C2r3qFRnfd7ttbSvvRrF3v/S6R4rfNQ+k5nRF+pmX4PNsIwTevMQnTDQ5116
	 o1D6lP0cEvolOj8+T0LtAlyY7OuOrRWscH/21l6PGiIU1d1wT8IKMJeHr6MMD3ArvtQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ilvB3+q7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0ED2A606A31D
	for <linux-rdma@vger.kernel.org>; Fri, 11 Dec 2026 11:14:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ilvB3+q7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9A4291F0092B;
	Fri, 11 Dec 2026 11:14:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796987643;
	bh=7lLn84T8fKYte14bpEKX7S8tqTBJT6XwiU1/KiUMCBo=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=ilvB3+q7KJv0XpYTIxnZVm4hVj48zl3McEP/PiIMMi4PkUeiCHOuHtBvZAJbg1svs
	 UU1/seeGGfC8WwL7tsBbvAqSXxjTYyJLWuICF2lelleW1K3E1Y8kIxM/ZM+0ENTADD
	 x44zHDUXyPb+FCirLIj2mQ902wnIJP0Fjvq5oUe5wRsygCXQbct8yK9dXEpYYkNZwD
	 R5+tysvdt3B+pX3yog2PWmQetQzPTpdsVAn8DJS1YVQ3+qhgs2ouqGI94l59vb//SU
	 juMTSMLPUx3WiF6QLb6BddGhkDvQsIgApmYwPAyJd2o1b1UEHogsTv7YJg5W7uSVwc
	 paCCfwzW7lfhQ==
Message-ID: <sashiko-outbox-263237@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 0/5] RDMA/rtrs-srv: bound what a client can make the
 server read and send
Reply-To: sashiko-reviews@lists.linux.dev
To: "Mar Dominguez" <mar@talkjune.com>, linux-rdma@vger.kernel.org
In-Reply-To: <gHnUN3E8fESRXieaRIS32bg0oviaKyD8GSyB@talkjune.com>
References: <gHnUN3E8fESRXieaRIS32bg0oviaKyD8GSyB@talkjune.com>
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
Date: Fri, 11 Dec 2026 11:14:03 +0000

Sashiko has finished reviewing this 5-patch series:

- Patches 2-4: no issues found.
- Patch 1 ("RDMA/rtrs-srv: answer a READ from a copy of its requ..."): 1
  potential issue (1 High)
- Patch 5 ("RDMA/rtrs-srv: read the message type and usr_len of..."): 1
  potential issue (1 Critical)

Detailed reviews have been sent as separate replies to patches 1 and 5.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/gHnUN3E8fESRXieaRIS=
32bg0oviaKyD8GSyB@talkjune.com
