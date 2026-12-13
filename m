Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.27.60.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797199790;
	b=sWg2Wy3ghDf39rC2lyk3BbfoYo2b7pkRLg07PFGcqjJMHH+Nk+k5Q3ETg1p3a/BOrSsO
	 FWtvG+nGP57D9umHo2jEQWuvKp3lDmW2nyP0xdtaM41OIOsyLfs+h2eGPmSQnMjZyLQZi
	 prw8kQFZiU5WDN5VQEfcf2mnCBJEzZC6tZ0Al1SnStztdDdyk29VGgSFUpt4aSaNgHvti
	 zcFd7/n9eJh/78zM81ofaO9mbCOahKSZyfTaZor4kl+0+5m4fvVxsaNex4+CNv1HkJPwz
	 jF6J7o8kB++TNpQtxRfuUIIBel5NdCXcqNDECDyiljGiG+Q6Z9Nom4rqYQQia13WXYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797199790;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=uSuEAIxduqw42WtB8IjlhKdY5xOTdJxDPtIL2Qf+eZk=;
	b=FWVnR9KJsPLHf/Gd3VsuV6+nB1ipG7N04mjVbQtlAjCTwed6ZVmPD+kIhFwRo+IsULRH
	 2I+5mAXfXywBlkfNflc1L5y9w5Onxh/n8TSkaz65U+k9drbJijC4N12Czsizz4PYIbTUG
	 z2CJZVZFix+/+fw535TVDtr5qlF7ZGbqI04ydfo5XPQVGauMP6J9OCtZHCCEpEM/fOIfh
	 5D6YdQD/YSDAL1ztLxebaCzSEaVX5uKCw3ccDm5p/4SxTCIcL2tE+seWBu2xDiVUzaZAf
	 A1r6SILnVEQ65vh27QO7AHo6FCKWSrhz9jBx8reyt/7Fy/YEL79qA8Mn2tiKVHXBd+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=corp.free.fr;
	spf=pass smtp.mailfrom=corp.free.fr;
	dkim=pass header.d=corp.free.fr header.i=@corp.free.fr header.a=rsa-sha256 header.s=rcs header.b=QHeDDFlF;
	arc=none smtp.remote-ip=212.27.60.169
Received: from rcs.proxad.net (rcs.proxad.net [212.27.60.169])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0A56606A31D;
	Sun, 13 Dec 2026 22:09:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C0A56606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=corp.free.fr
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=corp.free.fr
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=corp.free.fr header.i=@corp.free.fr header.a=rsa-sha256 header.s=rcs header.b=QHeDDFlF
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=corp.free.fr; s=rcs;
	t=1797199787; bh=9s7eEf38Tnq26i+mhQg/CfcE25chLW3MsNz1cP2xnaE=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=QHeDDFlFOOxhLj4tS6H9bymtE7Gi0C9jqYCI/PdVHtCsubLtY7gZtowQucv0SluzK
	 gSXioZ/D/WVM9/rWkFWZEAyvYroQNhUVtPWetlV8Cp8jlGeIZym1ujdLat+hjvkqYZ
	 WZQaRlTXEUV0PgjO7PbdZ/33lRTntQWbyfCcS3nHJGM0QDCXc2PmyTOCJMLhpFs/qV
	 +vj0I5kvvJrynpi6J2SrUw9dUuG/AKZfZPJC0b8a+He1U+GKhaSw+wMVU30q36K73H
	 XPhZYDDPmFcHwMSrCW+Ag5xcRs3636KCmbcX+fdks5r6EVFvfORBnENV4RaVMqFCAD
	 oMqB1jL9ylhBQ==
Received: from [0.0.0.0] (unknown [213.228.1.188])
	by rcs.proxad.net (Postfix) with ESMTPSA id EBDCA44C011A;
	Sun, 13 Dec 2026 23:09:45 +0100 (CET)
Message-ID: <fce4d34e-7ffc-41cc-bcbf-dbf58ac2a6bf@corp.free.fr>
Date: Sun, 13 Dec 2026 23:09:45 +0100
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
Subject: Re: [PATCH net-next v4 2/6] net: flow_dissector: add a GTP-U TEID key
To: netdev-bot+sashiko@kernel.org
Cc: saeedm@nvidia.com, leon@kernel.org, tariqt@nvidia.com, mbloch@nvidia.com,
 jhs@mojatatu.com, jiri@resnulli.us, andrew+netdev@lunn.ch,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
 pabeni@redhat.com, horms@kernel.org, willemb@google.com, jianbol@nvidia.com,
 donald.hunter@gmail.com, corbet@lwn.net, skhan@linuxfoundation.org,
 rdunlap@infradead.org, dsahern@kernel.org, idosch@nvidia.com,
 shuah@kernel.org, netdev@vger.kernel.org, linux-rdma@vger.kernel.org,
 linux-doc@vger.kernel.org, linux-kselftest@vger.kernel.org
References: <20261209160921.274900-3-acassen@corp.free.fr>
 <179718368375.3136.15203943544416167925@kernel.org>
Content-Language: en-US
From: Alexandre Cassen <acassen@corp.free.fr>
In-Reply-To: <179718368375.3136.15203943544416167925@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 12/13/26 18:41, netdev-bot+sashiko@kernel.org wrote:
> [Severity: Low]
> Should this check the GTPv1 header before treating hdr->gtp.tid as a TEID?
> 
> Here the only test is the UDP destination port. hdr->gtp.flags (version
> and PT bits) and hdr->gtp.type are never looked at. So any UDP packet sent
> to port 2152 has bytes 4-7 of its UDP payload stored in key_gtpu->teid. In
> the software path, such a packet can then match a TEID rule in flower.
> 
> The kernel-doc for struct flow_dissector_key_gtpu describes the field as
> the "tunnel endpoint identifier of a GTP-U packet", but the parser does
> not check for that.
> 
> The in-tree GTP-U receiver checks the version before it trusts tid:
> 
> drivers/net/gtp.c:gtp1u_udp_encap_recv() {
>      ...
> 	if ((gtp1->flags >> 5) != GTP_V1)
> 		return 1;
>      ...
> }
> 
> Other parsers in flow_dissector.c do the same kind of check. For example,
> __skb_flow_dissect_gre() bails out when gre_ver > 1, and the PPPoE path
> uses is_pppoe_ses_hdr_valid().
> 
> Would it make sense to add a similar (hdr->gtp.flags >> 5) == GTP_V1 check
> here, and possibly a PT bit check as well?


v5 will check the version like gtp1u_udp_encap_recv(). It will not check
PT, like that function. GTP' runs on port 3386. The selftest will also
send a header with another version.
