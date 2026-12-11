Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.27.60.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796972517;
	b=pNCLrZgBmZ6rEzQlTUUFBwvs1u8AzIjWrKno5dbogOVhTVcfiT5RViT5Xvj6Hl4V/N79
	 09oELKFpHHMQ/8AScpHpSQMRtVAWcAsq3QI+e/khrwN0IMCWb+GntZilDOIEuXNNF9MqE
	 xJb/dYJok9bPAn4LtoqyzqfYtrvffW8W4jU58mec0hgo/GME2GaH8nFkkDquFPP/zk3OW
	 JNNGooRX20H/5Rg0FrnfEbXfohjVWsMemLOvtT0h9gqfjivl1E9F2WqQkFpXdYsZ4AiZX
	 Zq0N2Mra0Z4fXkitYuKiChqJ4AbvQnk5ejgUNXUffY0uhJbnYJPsybqO6Yw82Ov4dug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796972517;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=tbawYnjFMQiDW8b1618HrOzdf2ZombPBoZ5l44dTr7M=;
	b=XtelQHR2WokQPqysB7zcD/waxB+BT9T/qN3pYyF28/P51L6dQUokL1H4Chw4nE9d9Voj
	 DxmF035kO83bdMVBZT/OUYzkgezN3buWsgsbyztdwBq+T7BB57Z8MDqumDXlDaBFylkqH
	 fh2LcXNsDRcNFzIl7pS2YGcmB6RzQzYAhmtclsbtWZ7YE0p7yFtI1IurcYrZEbjMhIvHp
	 sfrIhXvUqrclsiQFwmmQWCELA19DAhkMBPTSCwrQMf8JlKJcsOA3dqaKRdLNzJqXnvXx9
	 1Lc6Xf5BGJXhN+rgGzk1g5MF5FPGQDo8G20h06BQB0QJGCFB6X3lAqk0sv4eNpLXQiw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=corp.free.fr;
	spf=pass smtp.mailfrom=corp.free.fr;
	dkim=pass header.d=corp.free.fr header.i=@corp.free.fr header.a=rsa-sha256 header.s=rcs header.b=WvuNmDmL;
	arc=none smtp.remote-ip=212.27.60.169
Received: from rcs.proxad.net (rcs.proxad.net [212.27.60.169])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A42C9606A31A;
	Fri, 11 Dec 2026 07:01:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A42C9606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=corp.free.fr
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=corp.free.fr
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=corp.free.fr header.i=@corp.free.fr header.a=rsa-sha256 header.s=rcs header.b=WvuNmDmL
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=corp.free.fr; s=rcs;
	t=1796972512; bh=BR4rQ13GC9Tt9p3m8zyCMi4wZUkKkoH3TAdlpYhMZ8Q=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=WvuNmDmLQN6D2cILV/tkhX7EAeWaG6hVydnGKiZYEAVm64Xwz9z9Hnbu5chJyR436
	 3AkP824cyEcV7z2T1rhyUdQW5AQXdysrtAb9quN6J8vrM7jNcP3R5uHXUHSKWMHJxL
	 ce/SM+DGdxa/Y5kz8Cuma6udl8HxqP36m0VOIiWsaYF6P915Z2ufD0SIpSXKH0qL1F
	 jQDRA+QmrbGwdUoAReAwHDhm73i2vmvsFu3U42S6liq2psfNLn/LOl56OpunWr5Ea5
	 tzp7aYvp9neJi9NDJBQU3T9b3BWdLYChs4s41pm4utPcQrlttrTrX0QF5PQfIZf7QU
	 IlNHmhtbQM2kA==
Received: from [0.0.0.0] (unknown [213.228.1.188])
	by rcs.proxad.net (Postfix) with ESMTPSA id E064D44C011F;
	Fri, 11 Dec 2026 08:01:51 +0100 (CET)
Message-ID: <a2df9a38-7b47-4180-a214-58c134d2d282@corp.free.fr>
Date: Fri, 11 Dec 2026 08:01:51 +0100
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
Subject: Re: [PATCH net-next 3/3] net/mlx5e: TC, refuse a tunnel key wider
 than the VNI
To: Mark Bloch <mbloch@nvidia.com>, Potnuri Bharat Teja <bharat@chelsio.com>,
 Saeed Mahameed <saeedm@nvidia.com>, Leon Romanovsky <leon@kernel.org>,
 Tariq Toukan <tariqt@nvidia.com>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller"
 <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Simon Horman <horms@kernel.org>, netdev@vger.kernel.org,
 linux-rdma@vger.kernel.org, oss-drivers@corigine.com
References: <20261209154644.254476-1-acassen@corp.free.fr>
 <20261209154644.254476-4-acassen@corp.free.fr>
 <7faff493-989d-466d-82f3-97ed0bc897dd@nvidia.com>
Content-Language: en-US
From: Alexandre Cassen <acassen@corp.free.fr>
In-Reply-To: <7faff493-989d-466d-82f3-97ed0bc897dd@nvidia.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 12/10/26 7:27 PM, Mark Bloch wrote:
>>   #ifdef CONFIG_MLX5_ESWITCH
>>   
>> +/* VXLAN and GENEVE match registers hold a 24 bit VNI */
> Should be "match fields" ?
> 
>> +#define MLX5E_TC_TUN_N_VNI BIT(24)
> 
> Is there a reason why VXLAN_N_VID isn't? used
no reason, thanks for pointing.

pw-bot: cr
