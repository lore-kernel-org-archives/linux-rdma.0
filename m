Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797795178;
	b=2X12GMbn+HPgkVN7Bw5fugtGC5nLTB+vs1omj6KfTMGvAXcHrRFxsfSKcDHrXZSPuTBJ
	 AuJT8nyPIL1yKRjQO7r7vMYNV9l56YadNJcLb6vxgAJtIp2d+5qR4gkrpRsoLBSvx6LZi
	 vxs69R23S9vVFphO73tpY+fUlytTw/tHbchv8j8bbqZL4yFHYrHgVME+3sDJISw0Zx66X
	 ldsiOPNGxY3C76c0nzZtw5U6Jeug/fJn0rNP9n9tRfFEGyOXWiHL63USSLvjeibkyhPbg
	 aaDkdMiwp89+SkBaGKqSXAe1cPOwxy+3T1zqJwJUDRy3nkly575hKTfKlZTGciHItcw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797795178;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=EW8yFDH3kbZAEm089Z4spLyW7rUlyLyI7OyqexKAjYg=;
	b=3t9jqYP0GRM8PwU1gfj0zYSMe/4fmLTJDncifHUFwmTzrq/asiqI2HbPnMDqjB5q2tU2
	 vZPJe08m/gyGQsPQ5XXO/aUVpSLIlMwHBIpU03YlkGPQermb53sF1ARgdl6sGbanRNzji
	 sUf+DuBLHULRCFNQlAL6VmHUSJRP2azsO/1XXzOCVnMlZ2JC5Eqq340Qcc5AFuouBv2P0
	 0RnM36mHe6fkAKXN9ZMWlFR6R4EwikLROBlA2wwFe0z6MBAM4IJpwAr9e3j+s94D6x6d2
	 OQy/77xY8XayIVyK8quhkXIJdr7AzKZWbhmS9+BhwZXHA79PoYVQNg29e6fWZ5A194Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=YAPoQ46O;
	arc=none smtp.remote-ip=95.215.58.169
Received: from mta1.migadu.com (out-169.mta1.migadu.com [95.215.58.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9EF30606A335
	for <linux-rdma@vger.kernel.org>; Sun, 20 Dec 2026 19:32:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9EF30606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=YAPoQ46O
X-Envelope-To: linux-rdma@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=Ppm89J/gQR/Yo1nQAF0uVwJDIlJmRV/YQdDaoEn5oW0=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797795174; v=1; x=1798399974;
 b=YAPoQ46OLdCt8o9jhepyaHrtZSva+5oqYVYHWgzxFHhCGbxRs9Mr6LPJyPQLxFx9GCpR0WCQ
 IAULLkvO4CBwphylTn+dP3yNRcJ7m+yhIbBV08yJnNTyalOqllXoN9s9srbQF4s9eG8ZEH5Iu4a
 9WtMW99LZNHpZ5IP/fI2d7S4=
X-Envelope-To: linux-rdma@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 8160070a99e1ce3b;
	Sun, 20 Dec 2026 19:32:54 +0000
X-Mizu-Trace-ID: 8160070a99e1ce3b
X-Migadu-Flow: FLOW_OUT
Message-ID: <61870662-0982-44a3-805a-d2795f3ff219@linux.dev>
Date: Sun, 20 Dec 2026 11:32:50 -0800
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH rdma-next 0/3] RDMA/rxe and siw netns placement
To: Geliang Tang <geliang@kernel.org>, Zhu Yanjun <zyjzyj2000@gmail.com>,
 Jason Gunthorpe <jgg@ziepe.ca>, Leon Romanovsky <leon@kernel.org>,
 Bernard Metzler <bernard.metzler@linux.dev>,
 "yanjun.zhu@linux.dev" <yanjun.zhu@linux.dev>
Cc: linux-rdma@vger.kernel.org
References: <cover.1797764032.git.geliang@kernel.org>
From: Zhu Yanjun <yanjun.zhu@linux.dev>
In-Reply-To: <cover.1797764032.git.geliang@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit


在 2026/12/20 3:00, Geliang Tang 写道:
> I found these issues while debugging NVMe over RDMA in a network
> namespace. rxe and siw allocate the device in init_net. The QP and CM
> sockets are not in the device namespace either. So nvme over rdma fails
> there.

Thanks a lot for your efforts in RXE. Please check this link 
https://patchwork.kernel.org/project/linux-rdma/cover/20260313023058.13020-1-yanjun.zhu@linux.dev/

Rxe can support net namespace now.

Yanjun Zhu

>
> This series puts the device in the netdev namespace and the sockets in
> the device namespace. The last patch adds a selftest check.
>
> The nvme-rdma changes go separately to the nvme list. Based on rdma
> for-next (51d3bd983).
>
> Geliang Tang (3):
>    RDMA/rxe: create device and QP socket in the netdev netns
>    RDMA/siw: create device and CM sockets in the netdev netns
>    selftests: rdma: check rxe device netns in rping test
>
>   drivers/infiniband/sw/rxe/rxe_net.c           |  2 +-
>   drivers/infiniband/sw/rxe/rxe_qp.c            |  3 ++-
>   drivers/infiniband/sw/siw/siw_cm.c            |  7 ++++--
>   drivers/infiniband/sw/siw/siw_main.c          |  2 +-
>   .../selftests/rdma/rxe_rping_between_netns.sh | 24 +++++++++++++++++++
>   5 files changed, 33 insertions(+), 5 deletions(-)
>
-- 
Best Regards,
Yanjun.Zhu

