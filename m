Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796139643;
	b=g2JqmR0R3yAHOew44wl8KB8HpCUANjkTqVlf4SawZ6onCzPayZsHuQDjXnTserjKVJLM
	 jVEi6PLspiWZ1A+tjOYhV46K1sKhSsfDDyYpBsMPKw9JGqH/lCz/c560gJrESyAZlloSU
	 oytbuBO9vuGPtIpWzqf4jBGijSpcBLKZArR40QYCUwFU2UKCYwI9N89R3UlJ0ev1fmk/5
	 0A4+T+8Jhgsxr3QY60TkL9TNRyU+Dfyjm2fPxo6KVVFioYAr1Wi5JWtH9NlyqyiYxD2Gh
	 PlL0gTlGNoNEtGxsLK6KUU8wwqKY7sVhmCNKr6vAtrXkEupbSBmPzYay/zhQvHX6JCA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796139643;
	h=Received:DKIM-Signature:From:To:Cc:Subject:In-Reply-To:References:
	 Date:Message-ID:MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=K8uJY2U2K8HBgnxxOH9/36/deS4mkiTSzimpWhDCOsI=;
	b=q6R18mPIJWM12dWjwi7zp5fr4c7trKUaidXSNvFCXjbJfqdUoBp/xUkYmK67PnVE1f4q
	 47kCIKQB+fwOa3kwhPFq4tGG9zRAWYiAEDSYuFBYa/ysvBrRSxpvBaPYcn00qvdrHfcxX
	 SvFtywftlpr386muWK6JOvgJHflEdZ7CDKOU/4brsY1LfxMpCI6pjYfHSsE7+WDGIDK5u
	 1Rf/tmlI3K1NqMurCSZEG7EGhUpgXh8KzDhZG6AwbfvuC6jNacVPvIMW5edIRMGLZeOcr
	 Kj8KTuj6zHoVxefZtIVSfT28zkx5y0h8qCP4YozlaEbT3KqB+3x8OUrZ7b2Ou1hGBdg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=h1BsbJtq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45169606A31A;
	Tue,  1 Dec 2026 15:40:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=h1BsbJtq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5E30B1F000C1;
	Tue,  1 Dec 2026 15:40:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796139642;
	bh=K8uJY2U2K8HBgnxxOH9/36/deS4mkiTSzimpWhDCOsI=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date;
	b=h1BsbJtqkUacT7ZLsIGmBpFsX33IQ8lkChgJ+0Tuuq7N1OnO7V8hnIRB32xs8ERDu
	 W/NOPbTNVixR6gNSUEso8H39XfBzREtsYrL9JUyYtacZ0t/2DpW1WXa4h8ji3iZEuC
	 A8xrB10WfBn6m3OB/ObwEIqjhAthZkMlfGohAc89hTCiJXOfL6r2vD1+5egPV4e1Jo
	 65jY/gEE+efGazw6CNY9gkoJQCklu8d3SlngwECiVf/w8JxR+SDuLu0VXesygV3pNE
	 IwcSm06tU8tIqwwcqr++GsRxlsMmNuFbSCODRoWXNvGlZBlfaw3u3mfRO7Uc2bHhTt
	 YufablnrXcTSg==
From: =?utf-8?B?QmrDtnJuIFTDtnBlbA==?= <bjorn@kernel.org>
To: Dragos Tatulea <dtatulea@nvidia.com>, Saeed Mahameed
 <saeedm@nvidia.com>, Tariq Toukan <tariqt@nvidia.com>, Mark Bloch
 <mbloch@nvidia.com>, Leon Romanovsky <leon@kernel.org>, Andrew Lunn
 <andrew+netdev@lunn.ch>, "David S . Miller" <davem@davemloft.net>, Eric
 Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo
 Abeni <pabeni@redhat.com>, netdev@vger.kernel.org
Cc: Stanislav Fomichev <sdf@fomichev.me>, Mina Almasry
 <almasrymina@google.com>, linux-rdma@vger.kernel.org
Subject: Re: [PATCH net] net/mlx5e: Report a down device as -ENETDOWN to
 queue restarts
In-Reply-To: <832b3e4b-1184-4b06-a8cb-69b30fe2756f@nvidia.com>
References: <20261201113925.1245805-1-bjorn@kernel.org>
 <832b3e4b-1184-4b06-a8cb-69b30fe2756f@nvidia.com>
Date: Tue, 01 Dec 2026 16:40:39 +0100
Message-ID: <87ld69ovpk.fsf@all.your.base.are.belong.to.us>
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

Dragos Tatulea <dtatulea@nvidia.com> writes:

> On 01.12.26 12:39, Bj=C3=B6rn T=C3=B6pel wrote:
>> diff --git a/drivers/net/ethernet/mellanox/mlx5/core/en_main.c b/drivers=
/net/ethernet/mellanox/mlx5/core/en_main.c
>> index 227695dfa51d..43ca52c55297 100644
>> --- a/drivers/net/ethernet/mellanox/mlx5/core/en_main.c
>> +++ b/drivers/net/ethernet/mellanox/mlx5/core/en_main.c
>> @@ -5735,8 +5735,11 @@ static int mlx5e_queue_mem_alloc(struct net_devic=
e *dev,
>>  	int err;
>>=20=20
>>  	mutex_lock(&priv->state_lock);
>> +	/* Core takes -ENETDOWN as nothing to restart, as when a memory
>> +	 * provider goes while the device is down
>> +	 */
> I'd drop this comment. Other than that:
> Reviewed-by: Dragos Tatulea <dtatulea@nvidia.com>

Thanks, I'll spin a v2 w/o this.
