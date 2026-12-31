Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.27.60.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798696021;
	b=ztLMeyqG65NGAbR2BfBR4e3/S1dguUwWciHUGc74hpvkuLzTRlPmzjNZ8J2Boe1NdSWx
	 dJyRqVCA3etmuTfIi2iVgD60eKNy6ee+L4tQl7+zMUUDOFg1SDwgE1eK9g1A8bX+iBL0d
	 u5N537jKiudCx8K1AJJPcywooZyIYotOkdvKfpmijyRzzh3cf4kPeLsl1S5/3/GMkAa1N
	 UO7YqmZW71IsJoRSLl5rjJFRUjVI04wFqHkAUXhFS4X72jH7O1ZFKFhbcTYmb8zXGQQwt
	 LVSMiyX1mLnHFmitYi6+/Mn/iYRuaPIdHBkwDnjDQb3r2Q0huqP7WyNMtIRoCnO2GBw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798696021;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=fEBcY5LL0UaZdkiCBvXZtTo+sjSRl9nmnUS1bpuXH6E=;
	b=ouT/mja5CEXXLoLoCJG1ehD4soty6NHnlIt0oJfSTkSP8AaffiisyTS1Lh5APjTxcMx1
	 ypMvDOAwcZLrjbS7rF7a/E9W2zNrtFO7t69YM0exCJnTbuCyz6Q6hXK/Pjn+CNtQOkuyU
	 K+f1mCn1gxHnxT5IP6jj/Ae1uVUa3UvTHgLYSvuub/EW3nt+qZPbOnqCcMMKs4ak0nXQa
	 ee5b/LfO3zBsJUQzgJj/vJ3SMTfyVI52QEaAe3YRYA1VmU/bL0HoK4WkxyYMKGJOG5FS1
	 sZqr9f+5A2uVbSAehJYzSQgaloeQ/dsoZ1YZ453MphMSwOSvZ7yDIuaHwBgXgRfBEWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=corp.free.fr;
	spf=pass smtp.mailfrom=corp.free.fr;
	dkim=pass header.d=corp.free.fr header.i=@corp.free.fr header.a=rsa-sha256 header.s=rcs header.b=k7zqfccD;
	arc=none smtp.remote-ip=212.27.60.169
Received: from rcs.proxad.net (rcs.proxad.net [212.27.60.169])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7195D606A31F;
	Thu, 31 Dec 2026 05:47:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7195D606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=corp.free.fr
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=corp.free.fr
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=corp.free.fr header.i=@corp.free.fr header.a=rsa-sha256 header.s=rcs header.b=k7zqfccD
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=corp.free.fr; s=rcs;
	t=1798696012; bh=3q/cmCSEwFn1ZikMGdc18gVDA1C+ebaK3uHPLDpx350=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=k7zqfccDSqJIKx1UDgshlB27EjsFs7gJ/u0sMruh9Dn51MCqhyA0lsCAtc7ojHK6T
	 koId6pBB3AtxmFo+104z+uUGEBRW5+kk6Pz3VZp9/JjK4Z7JgbuldGuINMV8P/XK/A
	 OJtXtw2fEY885MGNpP9X2fbTlG0sW9s0B9UeJ4eu47RSHoiF3Zc2LClVXT/GjFlBax
	 a84vTB/bgG4d1M/6bhPPzOVmOly8V2ludD1fing9X3lys2/0tMMxlyyDKzuMZpxieT
	 dYDvliY0XLPJfmZeuub85b6drGEuuqP2chiUd86p7CicBRhwZ9V6o1FHQvjJgspYzb
	 N2XZ1SrN8vvGQ==
Received: from [0.0.0.0] (unknown [213.228.1.188])
	by rcs.proxad.net (Postfix) with ESMTPSA id D1FF644C0070;
	Thu, 31 Dec 2026 06:46:50 +0100 (CET)
Message-ID: <1861434e-95a5-43b4-a0f4-51d7aca1d845@corp.free.fr>
Date: Thu, 31 Dec 2026 06:46:50 +0100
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
Subject: Re: [PATCH net v3 1/2] net/mlx5e: IPsec, fix NULL deref on xmit of a
 decrypted packet
To: netdev-bot+sashiko@kernel.org
Cc: saeedm@nvidia.com, leon@kernel.org, tariqt@nvidia.com, mbloch@nvidia.com,
 andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, steffen.klassert@secunet.com,
 jhs@mojatatu.com, cratiu@nvidia.com, jianbol@nvidia.com, borisp@nvidia.com,
 dtatulea@nvidia.com, gal@nvidia.com, cjubran@nvidia.com, willemb@google.com,
 jarod@redhat.com, jv@jvosburgh.net, netdev@vger.kernel.org,
 linux-rdma@vger.kernel.org
References: <20261228143421.2496980-2-acassen@corp.free.fr>
 <179864141211.2435140.14228333207016190823@kernel.org>
Content-Language: en-US
From: Alexandre Cassen <acassen@corp.free.fr>
In-Reply-To: <179864141211.2435140.14228333207016190823@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 12/30/26 15:36, netdev-bot+sashiko@kernel.org wrote:
> Should an skb whose RX SA is crypto offload, and which has not completed
> xfrm_input(), be dropped and counted instead, either here or in
> validate_xmit_xfrm()?


Yes. v4 will drop it in the TX handler, also when the queue has no IPsec 
support. A port with IPsec support counts it in ipsec_tx_drop_no_state.

validate_xmit_xfrm() can't drop it. An IFB device on ingress gives the 
packet back to the stack. xfrm_input() then needs its secpath.


> Would a check in common code, or a shared helper, cover all of these
> drivers?


Not a check in common code for the same reason. The other drivers need 
their own test on the direction of the SA. I didn't run them.



