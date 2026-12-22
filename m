Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.27.60.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797958564;
	b=is64nSoiuVrmfegIwn1Q1v9flXWcRA22MZWxhTeOkq/tjwcg2OuN4o58c6wIMzUBD44P
	 DG6gTNtWUNT5stS8CYAQD4t2+fu4Kls3L3VcY+Cd7XxG8ddMm9+Eehsms1PaLXxNgJspw
	 tQXsMSE6HLc5ZI2SJPPrcLTrsRb7Dg3HGmF0fsNG3lwiiGQDMy3aH10c6FuevYoSwWM49
	 HiB7xAFuJK2Ier7HuRFMdnh4Ke3PLnn7EUDMAH1273AUDBcGVd4YmCdAll3y+h+rn391m
	 P0eUxrjWs2QoWku1+JaW38WGPMvMG9XNV2aNcsWL2CwRpx/Zpz5JH8OrqDBWF0FCOMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797958564;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:Content-Language:To:Cc:References:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=jMPsb1HW0fu3yCj/RVeKY9gKhsMtZvDiykE/fkdhuWg=;
	b=E22pwtkNCJfBmeEL4DHYe/ga71ExlGjuGSTOCg+w4VBQIqZkwxgwlO4z3BbR5mK7Qwco
	 4h26z9RwwoWj224IbVDIBaEDsEUzpmfGZ5RlCiHFC26wiN0faq8qZWLJAfiTkRxM58LND
	 xPPWXhGi19JhmtLacgAn4q8SjxGtCsxPZFoRfgSSbdTHs9sHtjDu7xmzG03Wxd9L3WtoZ
	 g/AGvkBf30e7a6i5c0E9ImPZH6I2nntcLNhWlnCk3cRppPEpCD+eKeVn/K1YvLM5udKJl
	 YofNkOFjc9xGgxorJb3yvXb7cSzi2b7KRXhjkhpN8B5RQXsaW7paecgQfonDT2W3kqw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=corp.free.fr;
	spf=pass smtp.mailfrom=corp.free.fr;
	dkim=pass header.d=corp.free.fr header.i=@corp.free.fr header.a=rsa-sha256 header.s=rcs header.b=YhCHxtBO;
	arc=none smtp.remote-ip=212.27.60.169
Received: from rcs.proxad.net (rcs.proxad.net [212.27.60.169])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C8E2606A31A;
	Tue, 22 Dec 2026 16:56:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0C8E2606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=corp.free.fr
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=corp.free.fr
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=corp.free.fr header.i=@corp.free.fr header.a=rsa-sha256 header.s=rcs header.b=YhCHxtBO
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=corp.free.fr; s=rcs;
	t=1797958560; bh=RiH7aL/SaTt1FGo1v/VPONm4KimfgdpVa28bO6t5NoI=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=YhCHxtBOlwaxl6ajoCNjf7sJXPSVkNhqNVOdc69WZkMkA2JUttgh8BXaTS2nIQ1Gn
	 832mH0zo0canrfO2E9ow64M6qa+Ym1tVfAGz48Xq5mm6+hkeNY60ce2CJVylmvfDl6
	 wymDeNPzIhbo9pSF4zKlkXEdz2WDzssyeaaUlP+QU39qh+ptQOrPkn2JTqV09J9i2J
	 CrFHPgE1RXN8UDW5tWPe8Xf2gEiToDhT+AKRMuqwj5co0WRd8fmo9GWV4ol3UADVAL
	 niFllEtZvmOnPa3agbSw/ZQ4r+KgSY50g1tjqk4pw5XGH8tHoO87X+U/g/asgNzwRg
	 NCx5ZUzkVwwOw==
Received: from [0.0.0.0] (unknown [213.228.1.188])
	by rcs.proxad.net (Postfix) with ESMTPSA id AA64A44C6BD8;
	Tue, 22 Dec 2026 17:55:59 +0100 (CET)
Message-ID: <3cd4b280-47cb-4c9b-a096-51df6d26460c@corp.free.fr>
Date: Tue, 22 Dec 2026 17:55:59 +0100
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
To: netdev-bot+sashiko@kernel.org
Cc: saeedm@nvidia.com, leon@kernel.org, tariqt@nvidia.com, mbloch@nvidia.com,
 andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, steffen.klassert@secunet.com,
 jhs@mojatatu.com, cratiu@nvidia.com, jianbol@nvidia.com, borisp@nvidia.com,
 netdev@vger.kernel.org, linux-rdma@vger.kernel.org
References: <20261217212006.1833772-1-acassen@corp.free.fr>
 <179785565209.3147.12363105294561058376@kernel.org>
From: Alexandre Cassen <acassen@corp.free.fr>
In-Reply-To: <179785565209.3147.12363105294561058376@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 12/21/26 1:20 PM, netdev-bot+sashiko@kernel.org wrote:
> [Severity: Medium]
> Can a TX crypto offload packet now leave the NIC unencrypted if it
> reaches mlx5e_xmit() without XFRM_XMIT set?


Yes. v2 will test the direction of the SA and no longer XFRM_XMIT. It 
only skips the IPsec TX handlers for a packet that carries an RX SA (as 
in validate_xmit_xfrm()). A packet of a TX SA keeps the same path as today.



> [Severity: High]
> Does XFRM_XMIT by itself show that the SA is an mlx5 TX SA owned by this
> netdev?


No. It reproduces with netdevsim as the bonding slave. v2 will add a 
patch that no longer reads the SA handle on TX. set_iv_op was its only 
use there. The driver still handles such a packet as a crypto offload 
request.

the device has no SA for it and sends it without encryption...


> If the slave is a different mlx5 function, the call succeeds, but the
> eseg is built with the other device's ipsec_obj_id.


eseg only carries the IPsec marker and the trailer flags.



> This uses the same CAP_NET_ADMIN tc mirred redirect mechanism as the
> reproducer in the commit message.
> 
> Should the new check also require a TX SA owned by this netdev? For
> example: x->xso.dir == XFRM_DEV_OFFLOAD_OUT and
> (x->xso.dev == netdev || x->xso.real_dev == netdev).


Not that way. include/net/xfrm.h asks drivers not to use xso.dev and 
keeps xso.real_dev private to bonding. A test on OUT would also send a 
packet of a software SA in clear text in the race above. The driver 
drops it today.


pw-bot: cr


