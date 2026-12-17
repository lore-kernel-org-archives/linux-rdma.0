Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.27.60.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797501376;
	b=IL2w5z7UcLp9BaUmCp2YF9nUyVh3kQ1hYStJq4VHFnSIobHIlbRzkkUs0eQ6tw1QGGop
	 2YuM7Rjw4P4Ds60t+llY1SJEBsFmjco4k2veSe4IDYgPwvtxs2aUmV1ESeiPDfGmuvpgw
	 m6IGkr4shQ0M/rtjYc1APKebvkv3qMlKNNITzy51hZk4Yts+FQrRySsijTkweiycH4nlN
	 Gi/37M97BnQlvH5Bzb15nRIMP0v0lje4mb9V0Gdqvp8O/q0RXqBcM0+JY90xc5lt9efPT
	 sdJmCNPLj6yWrWral1oBO9RamBa489RIZbdjZyU/vfugJ3CdhANGuMer2HIhvkV8LVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797501376;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:Content-Language:To:Cc:References:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=LzE/E7XxKdgIF/PDlBdqeYzIP94d81SeSaCCK4HA+S0=;
	b=wTrMA1SIor3etDMm1+obeCFrNnbodo1NQQpWF5LM0pFS9shLMngOFTUB1C37RJiXqRn2
	 asTFgHC44h7XDu5veWIGZ2IXMDDn+FgIWlWdapm9BtlR91Avbq0mbwbadFr2Ej+u3rR9j
	 YpFTnc37iyxz8CqXNueiHNLckCT7TVFY8qJOEZogrNbRSMEXbqaDXiXuQG0oOD42v/hxa
	 bMxLMk/71l5C2FgRMxKPHNnsw1AhOVcAksc+EiiHzL3l1XokljSinHZlLYcvDX76WtvnR
	 Mtc8w9WxGoXVryZ+1D1QxpWpovprdw3p5cfQfeNFMC85sjH2GS2JN3K3QgrNDt5opIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=corp.free.fr;
	spf=pass smtp.mailfrom=corp.free.fr;
	dkim=pass header.d=corp.free.fr header.i=@corp.free.fr header.a=rsa-sha256 header.s=rcs header.b=tZ+SXRc3;
	arc=none smtp.remote-ip=212.27.60.169
Received: from rcs.proxad.net (rcs.proxad.net [212.27.60.169])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BCBD9606A31D;
	Thu, 17 Dec 2026 09:56:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BCBD9606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=corp.free.fr
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=corp.free.fr
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=corp.free.fr header.i=@corp.free.fr header.a=rsa-sha256 header.s=rcs header.b=tZ+SXRc3
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=corp.free.fr; s=rcs;
	t=1797501373; bh=EJnixgaQ8r9rQujhfT7Ok7i118FTDgXhhRejB5Jg6t4=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=tZ+SXRc3VtLrrFSXVbcxg9oXUvAOBBHp2PMmywl23Y9GlNlDJkNKoiE4+pddDeA96
	 g0DoUVsZ3SToQxeXu+JmNJ0FCx8qUT6DdXbpQvfg7OFdQiTHf/als6eKH5fEGuC9bf
	 u5zFGYjyFBoYMUhekpdgT59RZTK5yLXUn8dJ+BXa8PDetv8HPU6dm59hsHCfhE95U3
	 V4nQrCDPO2E7HoKAHZp/ourJ6blKeTFb4OCIpqKjGq3qFcEpoOBGHgiC2U9Ak+5f40
	 Av6eF+CR9bMz/HFNTJPHGHUvTMXh73aGzrN1E9LvaF9C+2LGJOHNN6krjpqyL31NQ5
	 fR1gID6qXHbjA==
Received: from [0.0.0.0] (unknown [213.228.1.188])
	by rcs.proxad.net (Postfix) with ESMTPSA id 51DBE44C0BEC;
	Thu, 17 Dec 2026 10:56:12 +0100 (CET)
Message-ID: <bd34a8cd-2dc8-49a0-b67f-8643d84cba89@corp.free.fr>
Date: Thu, 17 Dec 2026 10:56:11 +0100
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
Subject: Re: [PATCH net-next v5 5/6] net/mlx5e: TC, match the GTP-U TEID in
 NIC flows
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
References: <20261214180145.1290933-6-acassen@corp.free.fr>
 <179746572334.3147.4116355059288917353@kernel.org>
From: Alexandre Cassen <acassen@corp.free.fr>
In-Reply-To: <179746572334.3147.4116355059288917353@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 12/17/26 1:02 AM, netdev-bot+sashiko@kernel.org wrote:
> [Severity: Medium]
> Can the offloaded rule match a different set of packets than software
> flower? Only gtpu_teid goes into the misc3 criteria and value, so the
> hardware match has no GTP version check.
> 
> In software, __skb_flow_dissect_gtpu() fills in the TEID only for GTPv1:
> 
> net/core/flow_dissector.c:__skb_flow_dissect_gtpu() {
>      ...
> 	if (!hdr || hdr->udp.dest != htons(GTP1U_PORT) ||
> 	    (hdr->gtp.flags >> 5) != GTP_V1)
> 		return;
>      ...
> }
> 
> For any other packet the dissected TEID stays 0. That leaves two cases
> where the hardware and software results differ:
> 
>    - With a non-zero masked TEID X, hardware matches any UDP/2152 packet
>      whose raw TEID bytes match X, whatever the version bits. Software
>      matches only GTPv1 packets.
> 
>    - With key & mask equal to 0, software matches every non-v1 UDP/2152
>      packet. Hardware matches only the ones whose raw bytes happen to match.
> 


v6 will fix this



> The commit message says:
> 
>      Unlike software, the card does not check the GTP version.
> 
> Is that accurate? fte_match_set_misc3 has a gtpu_msg_flags field, which
> holds the first GTP header byte, including the version bits. The driver's
> steering code already programs it when MLX5_FLEX_PARSER_GTPU_ENABLED is
> set:
> 
> drivers/net/ethernet/mellanox/mlx5/core/steering/hws/definer.c:hws_definer_conv_misc3() {
>      ...
> 	if (HWS_IS_FLD_SET(match_param, misc_parameters_3.gtpu_msg_flags)) {
> 		cd->match_flags |= MLX5HWS_DEFINER_MATCH_FLAG_TNL_GTPU;
> 
> 		if (!(caps->flex_protocols & MLX5_FLEX_PARSER_GTPU_ENABLED)) {
>      ...
> }
> 
> The sws steering code handles it the same way in
> dr_mask_is_tnl_gtpu_set() and dr_matcher_supp_tnl_gtpu().
> 
> When that capability is present, could __parse_cls_flower() also set
> gtpu_msg_flags with mask 0xe0 and value 0x20? That would make hardware
> agree with software for non-zero keys.


Yes, v6 will match version. Jianbo proposed gtpu_dw_0 for it. The 
version becomes part of the flower key. flower asks for version 1 and 
mlx5e programs it next to the TEID, for every action. The driver refuses 
the key when the device does not parse this field.


pw-bot: cr
