Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.27.60.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796677130;
	b=pWxol9FZmMKujmqOArWOscDkhawGZTSYoa4LYst7DUFYGSSnC87uKLxf/LudJiXCComP
	 7jbhyybt57/n9ino5WEJp1zdXeih/BgkKmAeyIdhc5mTkQyro9TwVWFwOdoruT+VvPEaB
	 sKtViwSnD3+a1DJT8qrUgK+dXHjqe2H4q4aTsGlcimNZdGo1B9PctCuuqgQh+lEzXsLOl
	 v/AwGlf3AkaXM7AWmiQSdbcnp/IDb2chvRFy1XboID6BrM2hrogIk/M+jj3wxobCeh+Hf
	 xUH7vV598Hai1465Nd6xxpuXSNFCf1mNvSN18fWHlwjawF99kvPtRVsJAZpuMrjRHRA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796677130;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=E3UFfbLz3MdGz14TvAhhu+mNYWD83pEIZAozcta7Hio=;
	b=FrbPTXpDEFS6SR1phYoIgrnpNqTM6Wwax0uxBukBS8+zLH8LF56BkgxmxjxzDBvzcD+Z
	 HTJVQU/zEsxeKcLmXtGTHMioC/yJUwwWf0xdsSFb/dK39hNZZDZi06vDHsx3CX/Q2eIDl
	 /XjDQl/vpwANe3Tz5Ra/kB/VewCzyAK5uIKG7Q7DUFgQnkptMiX4NoVcsjy1mMERTej+K
	 LUCQ9FuLHH408v8uIkR1nYIXM7dhyQtRAuaUvNZSNPmlqY2E05L0wFkTOOyQFKRlIxO62
	 BKnMWeVOMVNKoD8Riz+YKwDqCGwVikwEY9dE/ho85XlMgPKrzG9L2TW+sfFB5I/J7TQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=corp.free.fr;
	spf=pass smtp.mailfrom=corp.free.fr;
	dkim=pass header.d=corp.free.fr header.i=@corp.free.fr header.a=rsa-sha256 header.s=rcs header.b=r6J2cPEi;
	arc=none smtp.remote-ip=212.27.60.169
Received: from rcs.proxad.net (rcs.proxad.net [212.27.60.169])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA5DE606A32D;
	Mon,  7 Dec 2026 20:58:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AA5DE606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=corp.free.fr
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=corp.free.fr
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=corp.free.fr header.i=@corp.free.fr header.a=rsa-sha256 header.s=rcs header.b=r6J2cPEi
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=corp.free.fr; s=rcs;
	t=1796677120; bh=OF5HW5oO2HKmQx+M/jvdyDkiAU2wFVCsvdX7LDFLp5o=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=r6J2cPEipTltGEW44GqFxXqc4gY9SqAT4S1AJbx/rGd1CXHzcXYv7S++CeDvBQpcz
	 pLreBiGh2UUjJCJJ9Xnsu6Q/uJ3jWv0DTmF++N4aO+PAGwnyGH52AdhPkcfb+cfmv4
	 6nViZiOLI/WzDaUDvanM4DT2Q+IL7SQ8k9amEryd5RmcVOxE2++2aFjre0XhVt0aS+
	 VqJrXMmLoA1EKrAQUgcqFltwz7CMpOKTyA5IDADJzjIjyrh8qd++diHwvoCWtKE9te
	 vL0VZCwR13CFy+o67BS2KwmUYoK+qdt0xs5bfywj7X5Gc6RuRDIk+NEjHcFfnJvKWw
	 gGTCjjgRnSB5g==
Received: from [0.0.0.0] (unknown [213.228.1.188])
	by rcs.proxad.net (Postfix) with ESMTPSA id 6D27444C0BCF;
	Mon,  7 Dec 2026 21:58:38 +0100 (CET)
Message-ID: <8bed926a-ec78-49be-918c-10035f58763a@corp.free.fr>
Date: Mon, 7 Dec 2026 21:58:37 +0100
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
Subject: Re: [PATCH net-next V5 1/7] net/mlx5e: Generalize TC <-> IPsec mutual
 exclusion
To: Cosmin Ratiu <cratiu@nvidia.com>,
 "andrew+netdev@lunn.ch" <andrew+netdev@lunn.ch>,
 "edumazet@kernel.org" <edumazet@kernel.org>, Tariq Toukan
 <tariqt@nvidia.com>, "davem@davemloft.net" <davem@davemloft.net>,
 "sd@queasysnail.net" <sd@queasysnail.net>,
 "willemb@google.com" <willemb@google.com>,
 "pabeni@redhat.com" <pabeni@redhat.com>,
 "netdev@vger.kernel.org" <netdev@vger.kernel.org>,
 "kuba@kernel.org" <kuba@kernel.org>
Cc: "parri.andrea@gmail.com" <parri.andrea@gmail.com>,
 "doruk@0sec.ai" <doruk@0sec.ai>, Boris Pismenny <borisp@nvidia.com>,
 "daniel.zahka@gmail.com" <daniel.zahka@gmail.com>,
 Jianbo Liu <jianbol@nvidia.com>,
 "davem@davem-thinkpadp1gen8.ibmlond.csb"
 <davem@davem-thinkpadp1gen8.ibmlond.csb>,
 "ralf@mandelbit.com" <ralf@mandelbit.com>, "leon@kernel.org"
 <leon@kernel.org>,
 "linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>,
 "joasantonio108@gmail.com" <joasantonio108@gmail.com>,
 "linux-rdma@vger.kernel.org" <linux-rdma@vger.kernel.org>,
 Dragos Tatulea <dtatulea@nvidia.com>, Carolina Jubran <cjubran@nvidia.com>,
 "lcy8047@gmail.com" <lcy8047@gmail.com>, Mark Bloch <mbloch@nvidia.com>,
 "horms@kernel.org" <horms@kernel.org>, Saeed Mahameed <saeedm@nvidia.com>,
 "aleksandr.loktionov@intel.com" <aleksandr.loktionov@intel.com>,
 Gal Pressman <gal@nvidia.com>, Patrisious Haddad <phaddad@nvidia.com>
References: <20261129120331.1910180-1-tariqt@nvidia.com>
 <20261129120331.1910180-2-tariqt@nvidia.com>
 <fa2825eb-5e1e-4028-8a2d-8e877449d4d4@corp.free.fr>
 <64935ec449f56b584c3c0a968b13fd019291b51c.camel@nvidia.com>
Content-Language: en-US
From: Alexandre Cassen <acassen@corp.free.fr>
In-Reply-To: <64935ec449f56b584c3c0a968b13fd019291b51c.camel@nvidia.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 12/7/26 3:58 PM, Cosmin Ratiu wrote:
> But if you look closely, in switchdev mode, the flow_tag isn't set by
> IPsec (there's a rx != ipsec->rx_esw in patch 6 of this series),
> there's no PSP nor MACsec in switchdev mode, so the original
> restriction could be relaxed to allow IPsec and TC to coexist in the
> FDB domain.
> 
> But that is a separate change. You are welcome to submit those patches
> if you want, I can help reviewing them. But please don't make rule
> behavior conditional from skip_sw - treat that as an optimization, not
> as a condition for changing behavior.

Thank you for your reply Cosmin.

will try to adapt our current code and submit it to you.

I will send you off-list current code status my side, in fact we are 
running a patchset to make it work in NIC mode too, by introducing a 
post-decrypt chain in order for tc to match rules and keep the same 
order as FDB doamin (and tc sw filter) (a recirculation mechanism has 
been introduced earlier for RSS, Jianbo if I remind, I plugged the 
post-decrypt chain here).


Thanks,
-- Alexandre
