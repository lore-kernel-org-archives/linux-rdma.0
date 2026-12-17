Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.27.60.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797500404;
	b=sY4kUADsc56PYy950YKyUEo7kPlm0KilNKxPFpwQPs10nxfGqsrsHYvbf1HoxnQwGNzf
	 w2fc9frM7HJ0JnhghuARjVSEeEaZgAYfTiDimI1l2Ekkzqt3e+N2vsI7wnygdFQ2CxM5b
	 HKezpVX7sU3A7jmuL7TQwfFG7UDMk4PPOO0FC+GbHyTaB4wZxy6hYRU0nb/JbyQR9etGJ
	 aurLI4KPj+6KT0dhks4nTk7Yz5QGqaceEihyVNiHBWRCfS4bTHdy8z6tdnmrCoj6SA9AO
	 srXYbNiTQU0Fwa2RdF3eadvGC8oCyRYl7LVkrvZt0pvjvHGURi9Op2p3h8k8B8reENg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797500404;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:Content-Language:To:Cc:References:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=Uwmzdp63ruQH4bJggDPmrdvszudE+A0KOu2VoAH8Fa4=;
	b=dcBLlD/pM729d2nwJ2BswzMFt+05igqpPxsy8aKxKeEezUYI+gU7WU2Z03c3/G4rAiVq
	 JedpMt16t9yR2s4Mr0H3McjwXV/VUNUdv7cR+JWS7Q162lczXmWymwhhPu8Jz9hVwQhF6
	 KGDen0+R4z0W2XVexDyyISIv+fPGgB+mx5AQPKbdEalU1t6cPck1jkDax/yWP6j0fP9RQ
	 /LF5CcUfI58dyM+8Z/K+R3o+yfH6ACOPs9zSYrVMugq715hfztOMg/SDOZvcldbg5t1Wx
	 mw/2j7c/hxQ8reCVCigcmtQV86QV0ANVTZ9pb7i938Pk35VrL0q9XwuxI9D0Mtjzkqw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=corp.free.fr;
	spf=pass smtp.mailfrom=corp.free.fr;
	dkim=pass header.d=corp.free.fr header.i=@corp.free.fr header.a=rsa-sha256 header.s=rcs header.b="mK7xi/CE";
	arc=none smtp.remote-ip=212.27.60.169
Received: from rcs.proxad.net (rcs.proxad.net [212.27.60.169])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88E66606A31D;
	Thu, 17 Dec 2026 09:40:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 88E66606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=corp.free.fr
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=corp.free.fr
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=corp.free.fr header.i=@corp.free.fr header.a=rsa-sha256 header.s=rcs header.b=mK7xi/CE
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=corp.free.fr; s=rcs;
	t=1797500402; bh=bNOfLS9OLhCTDNH1g2OUP5ECQrhVwvmJKX9EMChhiBk=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=mK7xi/CEGtrCHV6V8klBGq9swBTpEpGCiua1RTKyyCfMXg8bVFUlmxOtmWhg4/sED
	 zfvNsJLrsgxOS49c/pHW3xS8jcPKgbFKBtZCs/UD8AaRksMFG1TJuT1CM5qei2tXHk
	 21nS02xOpVqSN1FhfxXtir2QyBYAaGIs241NtyOLn45rxYxVw46tS366shFOuIEXSW
	 Ex4xAiy9LBHjCrVyCh2WenfukrkF9P2tqKcD+pYG6sbWN7cknNTgUyhhk848ePKaR1
	 ZwQJtqN0v2N7/sRyq5ilpzNXEzD5YTouq7D3PlaxB0NsP2XT1NteGG7NqQ08caleP2
	 Hl4xFmJfZTdjQ==
Received: from [0.0.0.0] (unknown [213.228.1.188])
	by rcs.proxad.net (Postfix) with ESMTPSA id 5531F44C007E;
	Thu, 17 Dec 2026 10:40:00 +0100 (CET)
Message-ID: <baf230ee-5fc0-4d35-b6f4-af3bafe33221@corp.free.fr>
Date: Thu, 17 Dec 2026 10:39:59 +0100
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
Subject: Re: [PATCH net-next v5 3/6] net/sched: cls_flower: match the GTP-U
 TEID
Content-Language: en-US
To: netdev-bot+sashiko@kernel.org
Cc: saeedm@nvidia.com, leon@kernel.org, tariqt@nvidia.com, mbloch@nvidia.com,
 jhs@mojatatu.com, jiri@resnulli.us, andrew+netdev@lunn.ch,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
 pabeni@redhat.com, horms@kernel.org, willemb@google.com, jianbol@nvidia.com,
 donald.hunter@gmail.com, corbet@lwn.net, skhan@linuxfoundation.org,
 rdunlap@infradead.org, dsahern@kernel.org, idosch@nvidia.com,
 shuah@kernel.org, netdev@vger.kernel.org, linux-rdma@vger.kernel.org,
 linux-doc@vger.kernel.org, linux-kselftest@vger.kernel.org
References: <20261214180145.1290933-4-acassen@corp.free.fr>
 <179746572129.3147.14909368961286671677@kernel.org>
From: Alexandre Cassen <acassen@corp.free.fr>
In-Reply-To: <179746572129.3147.14909368961286671677@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 12/17/26 1:02 AM, netdev-bot+sashiko@kernel.org wrote:
> [Severity: Low]
> Is the port 2152 requirement enough to tell a parsed TEID of 0 apart from
> a packet where no GTPv1-U header was parsed?
> 
> fl_classify() zeroes the skb key before dissection. For UDP,
> __skb_flow_dissect_gtpu() in net/core/flow_dissector.c then returns
> without writing key_gtpu->teid in these cases:
> 
> net/core/flow_dissector.c:__skb_flow_dissect_gtpu() {
>      ...
> 	hdr = __skb_header_pointer(skb, nhoff, sizeof(_hdr), data, hlen, &_hdr);
> 	if (!hdr || hdr->udp.dest != htons(GTP1U_PORT) ||
> 	    (hdr->gtp.flags >> 5) != GTP_V1)
> 		return;
>      ...
> }
> 
> So a UDP packet to port 2152 with fewer than 8 bytes of payload, or with
> GTP version bits other than 1 (GTPv0, GTPv2, GTP' or garbage), still
> passes the required dst_port match and is classified with TEID 0.
> 
> When a BPF flow dissector is attached, __skb_flow_dissect() returns after
> __skb_flow_bpf_to_target(). That never fills FLOW_DISSECTOR_KEY_GTPU, so
> in that case every UDP/2152 packet reads TEID 0.
> 
> Any rule whose TEID/mask block contains 0, such as gtpu_teid 0/0xf00,
> would then match these packets. Flower has no "GTP-U header present"
> indicator, so userspace can't exclude them.
> 
> The commit message says:
> 
>    "It requires UDP destination port 2152, as spi requires ESP or AH. Any
>     other packet reads a TEID of zero and would match a block holding
>     zero."
> 
> This seems to cover only packets on other ports. Packets on port 2152
> without a valid GTPv1 header behave the same way.
> 
> The companion commit "net: flow_dissector: add a GTP-U TEID key" says
> that a header with another GTP version is "ignored". For a block that
> contains 0, wouldn't such headers match it instead?
> 
> The selftest in "selftests: forwarding: tc_flower: test the GTP-U TEID
> key" checks the other-version case only against block 256/0xf00. That
> block doesn't contain 0, so the test would not catch this.
> 
> Could the commit messages describe this, or could the key record whether
> a GTPv1-U header was actually parsed?


v6 will record it. The GTP version is now part of the key. It reads zero 
without a GTP-U header, and flower asks for version 1. A packet with 
another version or without a header no longer matches a block holding 
zero. The selftest sends both and checks such a block.

A BPF flow dissector does not fill the key. A TEID rule then matches no 
packet.

