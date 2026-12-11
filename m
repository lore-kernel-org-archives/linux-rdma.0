Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.10.208.61
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796982164;
	b=Gr6d6lQfP1J3twtXjbg3+Dgf88TFX7Fq4WR+Vv5om4KZZtxP1TaSeahfsarsws89Qvv9
	 F+Jq6pIRzAqYr2Ga3dCZTnuj/kVfR6f1hj+EE6WaHSSmU4f+oaEFN4qjvs+GKuRpSwkBE
	 fUn/cDKqvrSFQDCA2E4KpUbVzOnbUNz9e/13Stn+dTXkVnDe6XK4dehf+9A8L82HhiKXk
	 jdHwRvLOEMbJSDHNKy0//nf2cWIcaQWLU0nfyxXk7Z5LklMhShwPeE72iYmdnM5ZYRigc
	 aNFbqDsucPjwefyGU+IlnINtVJAKke69Dozpb5BSK76bSSc85FonBxyCwhPxan6cArA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796982164;
	h=DMARC-Filter:Received:DKIM-Signature:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:References:Content-Language:From:Organization:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding:X-Rspamd-Queue-Id;
	bh=0XK+5kiQdudpfjCsAVD04V4jgvNZ2DQu/ytXOqXR9ps=;
	b=jQpKI2in02DpSVvFZicrmE4hJv5Cuqy+6T04+2+BFvNgmoFs0fS5P4taHOVqJrwgOFW7
	 5rXqfZd5RrmUf3ObKBSardqW4ZlxASUelxTmSh2v8QQWZDOtliIimPxJCcpjGYowooP7Q
	 mpZ2opXZAWm9a3W5023Lhbru1aozCzaRYz/34HuuUMqVGaMeVkpYt956H0aU5SVXUC6Hd
	 9Nw/lbMWuqdfpbpf8jmcSTING8yKRr/jYqosjxrcu2CeWc0//z4UbYZ8MaerZtXsVlo3H
	 mRGwSjhLwuLrtLXKzV7sili9p0fyBJZONbO+qGn0ooFLI20XRjedF/6jXQl4Ys/H3zg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=mandelbit.com;
	spf=pass smtp.mailfrom=mandelbit.com;
	dkim=pass header.d=mandelbit.com header.i=@mandelbit.com header.a=rsa-sha256 header.s=MBO0001 header.b=qMxtdcK0;
	arc=none smtp.remote-ip=195.10.208.61
Received: from mout-b-201.mailbox.org (mout-b-201.mailbox.org [195.10.208.61])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44911606A6A7;
	Fri, 11 Dec 2026 09:42:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 44911606A6A7
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mandelbit.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mandelbit.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=mandelbit.com header.i=@mandelbit.com header.a=rsa-sha256 header.s=MBO0001 header.b=qMxtdcK0
Received: from smtp1.mailbox.org (smtp1.mailbox.org [IPv6:2001:67c:2050:b231:465::1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mout-b-201.mailbox.org (Postfix) with ESMTPS id 4jm4PD3R7SzLmgv;
	Fri, 11 Dec 2026 10:42:40 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mandelbit.com;
	s=MBO0001; t=1796982160;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=0XK+5kiQdudpfjCsAVD04V4jgvNZ2DQu/ytXOqXR9ps=;
	b=qMxtdcK0m78pbfNAMPkz24gTrWa9hJgtLHRRzeCDeh6TUbxDhHF5Fla8oHmiHm2wukyPeE
	qA7ChJaaBY65mx3mzahPiRw+LYNrtInXax+SQtZQpa79PqL4rhPP+/KBd5lBqH4wWAnT9W
	0sSCA0J7kEmAGscVwIRWEA7XwtVRLPgVkkqBOXg+X4UrUf21gh7K4yMK+oVqGWC5zHzSUh
	LH1mQLEtEhIWfxu42XkjBj6v/4CE/ZP1Jn0RBquoEnKEWhJN4You+PpJoi0bTThk/kF5MX
	IOH+aWfPr1UYo39LVglgJoaG365gfZI6DYQMeZM6p2ZUxCAnNnXqE8p7FC8nAg==
Authentication-Results: outgoing_mbo_mout;
	dkim=none;
	spf=pass (outgoing_mbo_mout: domain of antonio@mandelbit.com designates 2001:67c:2050:b231:465::1 as permitted sender) smtp.mailfrom=antonio@mandelbit.com
Message-ID: <c2fd8da3-af2f-4fa5-9f44-ee929e00e7d3@mandelbit.com>
Date: Fri, 11 Dec 2026 10:42:38 +0100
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
To: Paolo Abeni <pabeni@redhat.com>, Joe Damato <joe@dama.to>,
 netdev@vger.kernel.org, saeedm@nvidia.com, tariqt@nvidia.com,
 mbloch@nvidia.com, leon@kernel.org, dtatulea@nvidia.com, cratiu@nvidia.com,
 andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, ast@kernel.org, daniel@iogearbox.net, hawk@kernel.org,
 john.fastabend@gmail.com, sdf@fomichev.me, linux-rdma@vger.kernel.org,
 bpf@vger.kernel.org, linux-kernel@vger.kernel.org, bjorn@kernel.org
References: <20261104195241.1883539-1-antonio@mandelbit.com>
 <axnLW8wP1VYcqxLT@devvm20253.cco0.facebook.com>
 <axsU29oM2Fg2kNeG@devvm20253.cco0.facebook.com>
 <336ade9d-f559-427b-84fa-c41dc019239e@redhat.com>
Content-Language: en-US
From: Antonio Quartulli <antonio@mandelbit.com>
Organization: Mandelbit SRL
In-Reply-To: <336ade9d-f559-427b-84fa-c41dc019239e@redhat.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Rspamd-Queue-Id: 4jm4PD3R7SzLmgv

On 11/12/2026 09:14, Paolo Abeni wrote:
>> BTW: I just noticed this patch was originally submit over a month ago. 
>> I have
>> no idea, but my guess is that it aged out of patchwork (?) and you may 
>> need to
>> resend, but I really dunno.
>>
>> Before resending, you may wanna collect all the tags from this thread 
>> (esp
>> Dragos') update the commit msg to add all the tags and cite the various
>> performance numbers reported by people as evidence for getting this
>> applied.
>>
>> IDK though maybe the netdev maintainers are just waiting on ack from 
>> some one
>> or something? Not sure, but if it were me I'd probably resend.
> 
> We are simply more far behind the PW backlog than ever due to various 
> reasons.
> 
> After a couple of weeks patches are archived by PW and fall-off our 
> radar. If
> this is still relevant, it need to be re-submitted.

The patch [1] is in Awaiting Upstream state since almost the beginning.

I am assuming Jakub set it as such, because he expects any of the 
sub-maintainers (Saed, Leon, Tariq or Mark?) to pick it up and send it 
through a PR?

If not, I can just respin.

Regards,

[1] 
https://patchwork.kernel.org/project/netdevbpf/patch/20261104195241.1883539-1-antonio@mandelbit.com/

-- 
Antonio Quartulli

CEO and Co-Founder
Mandelbit Srl
https://www.mandelbit.com

