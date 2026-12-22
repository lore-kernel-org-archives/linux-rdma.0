Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.27.60.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797922175;
	b=ZeZNhcuVfquoesgnNHiLTN92Fk90ECFXq1ivPdvxfAaOAxbHvMV67Sc8ATB0d1+B9A1O
	 s7ndN0IQ+D//X3vY+tE1c71sYpjUrbvf6CWWKGr9tVLOKHaRTy/DBQZ7TMHCCzzJX7yeZ
	 FGOnHbhB8NIsPs+tJjCViXePAaxcqLiGcpIWHOALV8wMwFogpjgGINonaYH8cw6wJ6jmB
	 TnkH6C2suE5Wl8MSD6rRwRdNw5rxmnWjlfNloQv4ZCXdE0KFyFbfyj7NtbU8m0yVBiMiX
	 pDztfN10ubw8tUc9kZNAbCIrD7rM4kR+1+xmE2wBF48zUxNIhAFBRato2eWumqV3cCA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797922175;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:Content-Language:To:Cc:References:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=9MVricaeIsfHwowyahgno8bncWNFnAwMrpXYXhGfQIo=;
	b=FSOW3tw4+76c/4RaavMfJ2TvSoYs2+Daeac8wmLt7GgQPYiITxkjX6muorZggrHFx4kX
	 HGki4I28e7AJ/6Tg8sqhmsAu8TobU9CRGmnmbY5AopRYHQAjQxVBzkq6L67mDC8SM+M9x
	 JM89l9c8z7wESsYH6mC3f50YI/3b/hb9aDWneWzoN/jZq2rcXbSM4Zt046/yewN0rtziu
	 fW8k54p3rjIMM7vyPmOX31aS0gu7H870cpEqbNeP/QTNiHikdE3DHWx7smXFH09Z22SW9
	 ryUO3VAPFkorGkwcR38oJ9bAP9k9/JG6TImJuGEKpTQXK/i/lP1/6zi6rUg31Shk1aw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=corp.free.fr;
	spf=pass smtp.mailfrom=corp.free.fr;
	dkim=pass header.d=corp.free.fr header.i=@corp.free.fr header.a=rsa-sha256 header.s=rcs header.b=dduje0WX;
	arc=none smtp.remote-ip=212.27.60.169
Received: from rcs.proxad.net (rcs.proxad.net [212.27.60.169])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00DFA606A31A;
	Tue, 22 Dec 2026 06:49:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 00DFA606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=corp.free.fr
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=corp.free.fr
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=corp.free.fr header.i=@corp.free.fr header.a=rsa-sha256 header.s=rcs header.b=dduje0WX
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=corp.free.fr; s=rcs;
	t=1797922165; bh=4VADb6jeJavSQxNZs9ObXkOl+fEi/hHb7pibd2Ej/2Y=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=dduje0WXBHOjBotm3Cgs5AoL0sBbtjRvUyZbrAXUM5WruPAb8yIEsNO3hxgrddJ25
	 ELKo8gIhFzBOYHJBpp82rkfaPaxqDXzvJmaimL+goIs6VUyKuvMmh98nVvB1an44CL
	 95UOXjILDfYcSuC34B8oLayYqkdJ7x6btCGfLe8X6YA+oNwn/wFiBgcdHLju0ax71s
	 yoYiCZR+2RU38HHn9/7cAuBYwgGl5L8BYmiuBp1ujJMZU4EBPhhGdRGtIWYabK426W
	 IRxHI5zuhVFik85fnb9ic9IuLR7o1mtAjm1TTZ6hIgBs6ztB1mqtcRVJ4+4mkTW6/D
	 6IL6Ambqr2x+A==
Received: from [0.0.0.0] (unknown [213.228.1.188])
	by rcs.proxad.net (Postfix) with ESMTPSA id C27BC44C0AA4;
	Tue, 22 Dec 2026 07:49:24 +0100 (CET)
Message-ID: <0ee39880-82ab-46c2-ba6d-807dc3464332@corp.free.fr>
Date: Tue, 22 Dec 2026 07:49:23 +0100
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
Subject: Re: [PATCH net] net/mlx5e: IPsec, fix NULL deref on xmit of a
 decrypted packet
Content-Language: en-US
To: Jianbo Liu <jianbol@nvidia.com>, netdev-bot+sashiko@kernel.org
Cc: saeedm@nvidia.com, leon@kernel.org, tariqt@nvidia.com, mbloch@nvidia.com,
 andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, steffen.klassert@secunet.com,
 jhs@mojatatu.com, cratiu@nvidia.com, borisp@nvidia.com,
 netdev@vger.kernel.org, linux-rdma@vger.kernel.org
References: <20261217212006.1833772-1-acassen@corp.free.fr>
 <179785565209.3147.12363105294561058376@kernel.org>
 <4d7090af-9836-4be9-be61-5255fca3b9c5@nvidia.com>
From: Alexandre Cassen <acassen@corp.free.fr>
In-Reply-To: <4d7090af-9836-4be9-be61-5255fca3b9c5@nvidia.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Hi Jianbo,

On 12/22/26 3:59 AM, Jianbo Liu wrote:
> I missed these cases in my review. Both concerns raised by Sashiko look 
> valid to me.
> 
> Please drop my Reviewed-by for now. I'll review v2 again.
ack... I missed too.

will look at it for v2.


