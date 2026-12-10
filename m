Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796893402;
	b=ULy5BldR1xSKW+xUXW484+dkU5zeQ/phLVeJNmj+tRalTFpizntl/gXRMhJ6dS3EcWld
	 uSiDIJHS+9PM7VJXMhashTxrWS8cU3DqzJxo0eIXnTJlz+7XkvJqULDEa3xuuTGqa2MsY
	 d59xFy/7s7tvZiKeeGRmAQFhMzUehfLT3yDd+wFVgJ2bi9ss7FzP5+7l9V7/BMQgL1DWU
	 lYIykKm42ZvgQxA5yZ170HcJ6bGjVIOVmxIy3bbHMF+NsxukQGvE/mEi3UTrnrqGW4Ovi
	 2C939ULldDIlIlvcR7eoJb57a5AJLGcGi3GIcgVGlwldYF5+agDbb+nShvB6fd5M/Ww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796893402;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:Content-Language:From:To:Cc:References:Autocrypt:Organization:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=1Ng1s4jKM/Zof9UOGl5MA3THQfjnq5zOL34IsvABRBw=;
	b=LPDif3QuNCJZi4DMWkJ65Gr4zDyYQwGWGVthY7Ju39UX3hDn87qo75rl41eMyv0r2E3c
	 TkjVbu5s0G4CyWQUhSKVEFRo31Ncw7eYzD3m/R6mKcQfD/3qUX3UmTdorAinNtAh86T1s
	 Tj7Zrlj7blJWRL2alE2f+pFTPPVevgdZfw8+BMiDX0Zyh56Mexq1DohgpH2CNHLe5z6kX
	 rCqxyWadiMOARH8GW20rPyysPWyM0DdfRgmULpmAxlH7yYHPQHmRgFg4z2usJ57n6dodg
	 A4WR58jTws0IWRSOA1x6R/ALL8fUVoT86h//x4X7Ddtvb/cdtveMeXERmG1iAi2z+rg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=X8uq5nY+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC00D606A682;
	Thu, 10 Dec 2026 09:03:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=X8uq5nY+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BE23D1F00A12;
	Thu, 10 Dec 2026 09:03:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796893401;
	bh=1Ng1s4jKM/Zof9UOGl5MA3THQfjnq5zOL34IsvABRBw=;
	h=Date:Subject:From:To:Cc:References:In-Reply-To;
	b=X8uq5nY+UmT7oAwNwEYfI7Oty1t5xtJz96a7fs5ZgSJUm3F4MPDVkbyZohme//peM
	 zxerolzOoLCE1S2hNOe+irN3twHyZD59wuKWVaIygPB1xPNYjq9I/iHsVQPu1DOw1F
	 cQdDUAZLrXdTq9nlbDrcUbL86OCImn8Zob0x2WdId9gNhPdulxZgEUl/UB/Ib6KPUt
	 AX9rFSCWhVv696seb9QR8eupt+GfnN17d7AWafvS8yDQK88qLa1rbP9n3TVNOqBL2K
	 rozy5nfTeQ9uLOWQwPnpMKW1OZ078CpDhP6jIFOo/kZfbzcg3GF/XueJcqXe50QAJf
	 3eJc5vFwOlRjg==
Message-ID: <86427485-3b36-4a81-9e37-eac2253455e2@kernel.org>
Date: Thu, 10 Dec 2026 10:03:10 +0100
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird Beta
Subject: Re: [PATCH net-next v4 0/6] tc flower: tunnel key partitioning for RX
 queue steering
Content-Language: fr
From: Matthieu Baerts <matttbe@kernel.org>
To: Alexandre Cassen <acassen@corp.free.fr>
Cc: Saeed Mahameed <saeedm@nvidia.com>, Leon Romanovsky <leon@kernel.org>,
 Tariq Toukan <tariqt@nvidia.com>, Mark Bloch <mbloch@nvidia.com>,
 Jamal Hadi Salim <jhs@mojatatu.com>, Jiri Pirko <jiri@resnulli.us>,
 Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller"
 <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Simon Horman <horms@kernel.org>, Willem de Bruijn <willemb@google.com>,
 Jianbo Liu <jianbol@nvidia.com>, Donald Hunter <donald.hunter@gmail.com>,
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>,
 Randy Dunlap <rdunlap@infradead.org>, David Ahern <dsahern@kernel.org>,
 Ido Schimmel <idosch@nvidia.com>, Shuah Khan <shuah@kernel.org>,
 netdev@vger.kernel.org, linux-rdma@vger.kernel.org,
 linux-doc@vger.kernel.org, linux-kselftest@vger.kernel.org,
 =?UTF-8?Q?Asbj=C3=B8rn_Sloth_T=C3=B8nnesen?= <ast@fiberby.net>
References: <20261209160921.274900-1-acassen@corp.free.fr>
 <615eb1aa-5ee9-4c80-b4d1-0ce5a2b1c856@kernel.org>
Autocrypt: addr=matttbe@kernel.org; keydata=
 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
 lzVbFe7fduHbABmYz9cefQpO7wDE/Q==
Organization: NGI0 Core
In-Reply-To: <615eb1aa-5ee9-4c80-b4d1-0ce5a2b1c856@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Hi Alex,

On 09/12/2026 20:57, Matthieu Baerts wrote:
> Hi Alex,
> 
> On 09/12/2026 17:09, Alexandre Cassen wrote:
>> RSS cant spread GTP-U traffic between a few endpoints. The outer headers
>> barely vary and mlx5 does not hash the TEID. One flower rule per TEID does
>> not scale.
>>
>> Add a flower key for the GTP-U TEID with a mask and offload it on mlx5e
>> NIC flows with skbedit queue_mapping. One rule then steers a block of
>> TEIDs to an RX queue. This "TEID partitioning" supports fine-grained
>> session placement. In a 5G mobile network, the UPF can place a session on
>> a CPU by allocating its TEID from the right block [1]. Any scheduling
>> algorithm can then pick that block.
>>
>>   tc filter add dev eth0 ingress protocol ip flower skip_sw \
>>       ip_proto udp dst_port 2152 gtpu_teid 0x40000000/0xc0000000 \
>>       action skbedit queue_mapping 1 skip_sw
>>
>> The TEID key reads the packet as received, and software matches it
>> too. enc_key_id keeps its meaning, the key of a decapsulated tunnel. A
>> later series will add the same kind of key for the VXLAN and GENEVE VNI
>> and for the GRE key. This series builds on an earlier GTP-U work [2].
>>
>> Patch 1 adds queue mapping to mlx5e NIC flows. Patches 2 to 4 add the
>> TEID key to the flow dissector and flower, with its test. Patch 5 offloads
>> it on mlx5e NIC flows. Patch 6 documents the result.
>>
>> Tested on ConnectX-7 with firmware 28.48.1000 in NIC mode. GTP-U needs
>> flex parser profile 3. The selftest passes under QEMU and skips on a
>> kernel or a tc without the TEID key.
>>
>> Multiple AI tools were used to test this feature.
>>
>> The iproute2 support is posted separately as v2.
> 
> Just applied on the CI side. But in between, the CI validated this
> series with a non-patched IPRoute2 version and drop it, so:
> 
> pw-bot: new

Despite the new IPRoute2 version, the selftest is still failing:

============================== 8< ==============================
+ tc filter add dev veth1 ingress protocol ip pref 1 handle 101 flower skip_hw ip_proto udp dst_port 2152 gtpu_teid 256/0xf00 action drop
+ tc filter show dev veth1 ingress pref 1
filter protocol ip flower chain 0
filter protocol ip flower chain 0 handle 0x65
  eth_type ipv4
  ip_proto udp
  dst_port 2152
  skip_hw
  not_in_hw
        action order 1: gact action drop
         random type none pass val 0
         index 1 ref 1 bind 1
============================== 8< ==============================

=> So the "tc filter show dev $h2 ingress pref 1" doesn't show anything
matching "gtpu_teid 256/0xf00"

pw-bot: cr

Cheers,
Matt
