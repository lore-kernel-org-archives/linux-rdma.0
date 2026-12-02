Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.10.208.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796241376;
	b=E+5NnCovum1EAq+gJG9B+cUQgGAzQAWcxCwVUE/nBKMyIR5uFaAwCDMOzzoeky2bbJXI
	 l4GIHeqV5eWbvl9euFN6iTzelr01uTIR1hm3O7kZ/aNUHd/8Zu2mgs6R3zVJnl2lxnoDo
	 QfI7lBWd6GhuJ3/IMOGXrzJNFU4Hv5koNI+lGc6uAi2VLzfbPbKpMZp27/H8FE0Hb1zs5
	 YXG51hWvghPdreVrdaA0eENe8SONBD6B7cFfjiFuqNRHbLEh9+8lY5UwbWxUElsL8vkHD
	 an3VPkslqUp9ZpO+a06sc1Tb+XwQXOyjte83eRtytpN7shvrJ3kMXXY3FvndNWwGhgg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796241376;
	h=DMARC-Filter:Received:DKIM-Signature:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:
	 Organization:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-Rspamd-Queue-Id;
	bh=p5x0qAldmf9zFw+BPMn9awL0yntAPI2PsAYZv4rZz60=;
	b=oeM8XL+X5CFm02kIRFxkHuA4cQyMxcgmJwNX4K2S2feQxnEFy8S8oh+WfP1I53CL9yvY
	 7mL4LcLJIRPUL2j05/VsCCJ5NFGETMMKVpjYGzJ0gv4WwYnYekUkt+zUI06J2K5VG2tQ5
	 wtKsi40mM0klKm+kvqGnufBcnATpmP3UShkyCQWihHcJwJuQR8iBFqmjaoMBR1mHA00v4
	 jxdba7LzQmQ52WL+BhM8uXZGffkfORghBjdChK1h2ho3QWsX4yKlCd4zB4f5HTqRnYrH5
	 7hVDMGdJD/XNROxypmzjH2s58PPvfG5FP2Z9scLBuygUQKV7aai2Slrver27I7brLWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=mandelbit.com;
	spf=pass smtp.mailfrom=mandelbit.com;
	dkim=pass header.d=mandelbit.com header.i=@mandelbit.com header.a=rsa-sha256 header.s=MBO0001 header.b=cPQWRhWp;
	arc=none smtp.remote-ip=195.10.208.42
Received: from mout-b-112.mailbox.org (mout-b-112.mailbox.org [195.10.208.42])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 740DC606A322;
	Wed,  2 Dec 2026 19:56:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 740DC606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mandelbit.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mandelbit.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=mandelbit.com header.i=@mandelbit.com header.a=rsa-sha256 header.s=MBO0001 header.b=cPQWRhWp
Received: from smtp1.mailbox.org (smtp1.mailbox.org [IPv6:2001:67c:2050:b231:465::1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mout-b-112.mailbox.org (Postfix) with ESMTPS id 4jfpRF6hDtz5vYs;
	Wed, 02 Dec 2026 20:56:09 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mandelbit.com;
	s=MBO0001; t=1796241370;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=p5x0qAldmf9zFw+BPMn9awL0yntAPI2PsAYZv4rZz60=;
	b=cPQWRhWpchwZ2mlY8wYJMGB5bnIQkIBqiQkARy1Shi0bGDR5+KK9tiikIa4344GEbMYkJu
	HV0Yg1YvCcCDmd3KcNmRn1PFhQxuw3zL/qwkyMtIknhYKB5BzbH2GU8JJSCVbLb4QM4jyH
	Yh+vcZHELFF6acti8IuVMIjB5COl8BWImQRmdzlTe2U69/K2su56Q1ZDpA+zxJvggoSsiU
	E7MJzUYe9voJrVogVcw/MmVhD6IRgwSS9peHu2p35xccO5L4h/AcuJGQs14aix+ObDDx9r
	97lIcJ81vs5ZsiKCZptBGaNYSQDlt2EGzRpIrLW98u9ulGLzlSTC/+JXmY/rDA==
Authentication-Results: outgoing_mbo_mout;
	dkim=none;
	spf=pass (outgoing_mbo_mout: domain of antonio@mandelbit.com designates 2001:67c:2050:b231:465::1 as permitted sender) smtp.mailfrom=antonio@mandelbit.com
Message-ID: <d9b1fd6b-659c-4422-9d45-e1a39aa768ab@mandelbit.com>
Date: Wed, 2 Dec 2026 20:56:05 +0100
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
Subject: Re: [PATCH net-next v2] net/mlx5e: Prefetch the packet a few strides
 ahead in the linear MPWQE path
To: Dragos Tatulea <dtatulea@nvidia.com>
Cc: netdev@vger.kernel.org, saeedm@nvidia.com, tariqt@nvidia.com,
 mbloch@nvidia.com, leon@kernel.org, cratiu@nvidia.com,
 andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, ast@kernel.org, daniel@iogearbox.net,
 hawk@kernel.org, john.fastabend@gmail.com, sdf@fomichev.me,
 linux-rdma@vger.kernel.org, bpf@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261104195241.1883539-1-antonio@mandelbit.com>
 <a31e1e60-7e31-4a14-a087-428d1e3627f2@nvidia.com>
 <674eb8ef-c93f-4926-a760-62df154ed3eb@mandelbit.com>
 <20261125215233.3422038-1-dtatulea@nvidia.com>
 <b201287c-002e-421b-880e-be1da8419e37@mandelbit.com>
 <20261201112031.2657332-1-dtatulea@nvidia.com>
 <20261201141133.1747734-1-antonio@mandelbit.com>
 <42308b93-e0f3-4770-89e8-799e6d8f7901@nvidia.com>
 <a5a8052d-e775-4051-bcd0-d143d1970489@nvidia.com>
Content-Language: en-US
From: Antonio Quartulli <antonio@mandelbit.com>
Organization: Mandelbit SRL
In-Reply-To: <a5a8052d-e775-4051-bcd0-d143d1970489@nvidia.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Rspamd-Queue-Id: 4jfpRF6hDtz5vYs

Hi Dragos,

On 02/12/2026 20:31, Dragos Tatulea wrote:
> Reviewed-by: Dragos Tatulea <dtatulea@nvidia.com>
> 
> Thanks for this great patch!

Thank you for taking the time to meticulously review it!

Cheers,

-- 
Antonio Quartulli

CEO and Co-Founder
Mandelbit Srl
https://www.mandelbit.com

