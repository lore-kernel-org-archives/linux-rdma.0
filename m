Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796815274;
	b=TWF0DyqSX1fMyjxD1efaixAPB0Ih2gKnolIS/d9J5lLtDQAJPQQ4dsDb5zzXF7hnVKNk
	 K244lwaJPEnBfzwQwcL/dGA9snZqqOKj4lEMUYMZH6lbE72lz7RsPdEuAZiBo0e83HekV
	 3uwbPrJzgJks17Ey9UuuyJfYRn4Nj5SxhQLaXQySuwgZfzcdczOXq1p58BgOGtuonpiNf
	 jQFIy5i+431sK8hARaHm7+fI8MqV6xsT/yZVYxbjHIn5yGDqgSC4ddKphQpxWteRJYskm
	 gtPKwc129Ywgp0IiI/Loc/2R77CJXG8vrQfF0dTBxJFC+qAUoVHT2IM9i84P1JieukQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796815274;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Message-ID:Date:MIME-Version:User-Agent:Subject:
	 To:Cc:References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=kl6IBTsWuJTH5VGviLqunvUnqd2wvYVbHwGpT1TnZls=;
	b=YuTAcwC5MLGj46JJU0vOfyY2A1TC3Ot17STL/Mn4GT5h0RWL95ttR7zNAFHiawpQN3v9
	 XA4HffwL9GEJgOsXKaDXsk7v/2f7XZwh+86HiOo2SZkCBlC77Kdo2uLR0H8gJQWwIS6Pw
	 LRjjq3Hhl07PSQotepzwaGNW7mjcPV9m/mmAXILRxICAuy2eSO7nShewkfnrf+eSi5+2O
	 9raeoKH2ZWm/ZdUqnpbFZaQDQZezohHBD0Yme2a0mDWDQHkRoqy/GspYAUqXrQmg4UQqC
	 fvs4Z3oXLdjIshD5L53S5G3iQToqH9jWIxHKxayELqV9pZuyHfzJVuZJkQyeIMyO4Xg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b="egcz/QE3";
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=XrghOtx4;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1953B606A31D
	for <linux-rdma@vger.kernel.org>; Wed,  9 Dec 2026 11:21:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1953B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=egcz/QE3;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=XrghOtx4
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796815274;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=kl6IBTsWuJTH5VGviLqunvUnqd2wvYVbHwGpT1TnZls=;
	b=egcz/QE3frTxSHaiLwsFavWPghkdsSep3cWLUfYBGavfPp1G/mQSgHF91WuGx8V4GJr8oK
	3kUx2wUeMqSF3xWJSaudx2+1RTHWJSRClfaMeQhrn1GTO+i7cZJx9X2j6+XfiWuR541sgP
	iAdAj8tmuAKOHc/gmpa6TroWAdEdRH4=
Received: from mail-wr1-f72.google.com (mail-wr1-f72.google.com
 [209.85.221.72]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-636-PVOmRKyhNPKSVVM7S7gKMA-1; Wed, 9 Dec 2026 11:21:11 +0000
X-MC-Unique: PVOmRKyhNPKSVVM7S7gKMA-1
X-Mimecast-MFC-AGG-ID: PVOmRKyhNPKSVVM7S7gKMA_1796815271
Received: by mail-wr1-f72.google.com with SMTP id ffacd0b85a97d-4c42d1a8d38so572451f8f.3
        for <linux-rdma@vger.kernel.org>; Wed, 09 Dec 2026 03:21:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796815270; x=1797420070; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kl6IBTsWuJTH5VGviLqunvUnqd2wvYVbHwGpT1TnZls=;
        b=XrghOtx4G3AveaO4P4iajNy3L7hg2CnU08ObHfdfE5Ns1Ic4zg2jRs9wkoBUfS4S3b
         kQBU8E8qbaJ2Zil7a92Ab01vSb+xSnmTpBfNMJctddbNe5/MutCc51VqTHLwEYb6r1Hu
         X9jUtzBQr+pPKzboH6EWfyO2eB9WfrfqmBdi3CfsmYVdOcxmXTvTLa8/1yP63216Hy1m
         JLRFlMqznE/ha6aRZKka7YJPQ5xjFgwoJjEA/CKUQ/XYngSa+/6Mx0ErEFDqdWA1JPnC
         /otR+1OI4NRceLUGCDE+B3JQ43NIAkC81WqxFAt2cc7hXburx+6fkb2Z+puAuL1ijxh7
         2sSQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796815270; x=1797420070;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kl6IBTsWuJTH5VGviLqunvUnqd2wvYVbHwGpT1TnZls=;
        b=xPo9TGpeAaXB9UQyFbsoYSiEY8k8VWnJ2lzV2nz/vy9yPO/uQQOuu/vCwlxsVwcCnM
         /qnBhQ2Hxs81Z92gLloARJcsC7v6NUeHX08neTV5GciT1CibioNsiCDkStxqoNCPr5Jy
         kAL11ZD7+95mTQwlDbwEWdyDp+rOVIQIPk84CLwlzxNzOlmo+5tIwy33jX5sbuG8P2sM
         K+d/h0gx3+RkxKQn6RYz51790/1egzEYGJszNQV5F74iW5C/Iya6lUULzMmyv98nYhv/
         Vycc2XJuAQQo6x6aAqYuNwtqVdjDyG1DTrzq5T1vKn4LbrNXxtdTSgFg2PH9ZWC1zzzN
         NdiA==
X-Forwarded-Encrypted: i=1; AL+hErFC7Qslz7TXthXbW7uBMNkFK86Ob855ThxXJ1wygrYgJZo1TdbYRdsapv/VYecbrnGnExbuW1KaPu+i@vger.kernel.org
X-Gm-Message-State: AB4q+uEh4sfkvjpSiwuLbDs4kahkVrG1MuSXxzbLlEfZnpbCFvEXXWBb
	pQnOY0fQE/+c4YB7DlrVCA2fMomRRCBAyf0caMnI2MLCOZjFhCY25UxlDtEv4CT+kWkI6GoAg0M
	ox+fqMq0h47A9dTu87SSLzbq9XwWKROUGj7Z0vqL3RomkIhzCO18vNAQghcYomjg=
X-Gm-Gg: AZFdTZc8xbG7YmiVp7SVESQNOMHonnzluZEErDgvMN1QzD/EwGSbAkyhCs+gLu38/NI
	xdrp4eQqF7eEUArmj4R1RQGkDVqpyr0YjKGYuG4lyTJD+58tPWgPIICgJTN388a/se+G+V/gYc+
	37BvFlrr4IAOtoYliOIIa4lJSOz/t6brkVv4UoMzzGQaeVwHzeH6zTGkj+2RTtckUQ2R7fX08Zc
	F4do2kwkLwSyJxGAOj9o1vsgZvtnyxTnsLSaeU61aDmzavzSD1lO71OzMQgU2upgla3aIAUm7qg
	gKTnZQT8xTvPSiUTzS4gRxy+ob+slqZvDHGYXxHZWTZ68W6Nue/Jf1hWfz6piEO6Qnk4kwpm3Ez
	03tHTCEXl+RC9cURtd4ePGlqzK8XZtz6Zbd4yo/15GdC8QqWx01oDlFgAMsBvlOg8uR91wh/3yw
	YruBgvS3ESwetsIlaPsGO16cyHIjjphlQu9TS4z00kTNE=
X-Received: by 2002:a5d:594a:0:b0:4ae:43e9:da61 with SMTP id ffacd0b85a97d-4e040bf75bamr2745166f8f.4.1796815270560;
        Wed, 09 Dec 2026 03:21:10 -0800 (PST)
X-Received: by 2002:a5d:594a:0:b0:4ae:43e9:da61 with SMTP id ffacd0b85a97d-4e040bf75bamr2745129f8f.4.1796815270001;
        Wed, 09 Dec 2026 03:21:10 -0800 (PST)
Received: from [192.168.88.30] (ip231-128-192-82.pool-bba.aruba.it. [82.192.128.231])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e027be5b8bsm5740482f8f.9.2026.12.09.03.21.08
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 03:21:09 -0800 (PST)
Message-ID: <76fd599d-ba31-4a65-9e25-81ea53fd4e55@redhat.com>
Date: Wed, 9 Dec 2026 12:21:08 +0100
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
Subject: Re: [PATCH net] net/mlx5e: Fix shared buffer size underflow
To: netdev-bot+sashiko@kernel.org, tariqt@nvidia.com
Cc: andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, netdev@vger.kernel.org, willemb@google.com,
 alazar@nvidia.com, eedmunds@nvidia.com, gal@nvidia.com, leon@kernel.org,
 linux-rdma@vger.kernel.org, msanalla@nvidia.com, mbloch@nvidia.com,
 moshe@nvidia.com, saeedm@nvidia.com
References: <20261202131331.3445566-1-tariqt@nvidia.com>
 <179630377858.3146.2768042714544546840@kernel.org>
Content-Language: en-US
From: Paolo Abeni <pabeni@redhat.com>
In-Reply-To: <179630377858.3146.2768042714544546840@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

On 12/3/26 14:16, netdev-bot+sashiko@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue(s) to consider.
> 
> Critical: 0 · High: 0 · Medium: 1 · Low: 0
> 
> If you believe none of the issues are legitimate, please reply to each
> issue of Medium severity or higher and explain why the AI is wrong.
> If any of them are legitimate and you plan to respin, please let patchwork
> know by including "pw-bot: cr" as a separate line at the end of your reply
> (one such reply per series is enough).
> 
> - [Medium] The commit message says the request is refused "before any
>    register write".
> 
> --
> 
> net/mlx5e: Fix shared buffer size underflow
> 
> This commit adds a check to port_update_shared_buffer() that rejects a
> request when the new headroom is larger than the current headroom plus
> the lossy egress and lossless ingress pools. Without the check, the u32
> shared_buffer_size wraps and the wrapped split is written to SBPR.
> 
>> Refuse such a request before any register write.
> 
> Does this hold when one DCB_ATTR_DCB_BUFFER request changes both the
> prio-to-buffer mapping and the buffer sizes? More detail is inline
> below.
> 
>> diff --git a/drivers/net/ethernet/mellanox/mlx5/core/en/port_buffer.c b/drivers/net/ethernet/mellanox/mlx5/core/en/port_buffer.c
>> index 4720523813b97..622ea8d9b12a5 100644
>> --- a/drivers/net/ethernet/mellanox/mlx5/core/en/port_buffer.c
>> +++ b/drivers/net/ethernet/mellanox/mlx5/core/en/port_buffer.c
>> @@ -264,7 +264,7 @@ static int port_update_shared_buffer(struct mlx5_core_dev *mdev,
>>   			    lossless_ipool.size;
>>   	shared_buffer_size = total_buffer_size - new_headroom_size;
>>   
>> -	if (shared_buffer_size < 4) {
>> +	if (new_headroom_size > total_buffer_size || shared_buffer_size < 4) {
> 
> [Severity: Medium]
> Can a request rejected here leave SBCM already reprogrammed?
> 
> mlx5e_dcbnl_setbuffer() sets both MLX5E_PORT_BUFFER_PRIO2BUFFER and
> MLX5E_PORT_BUFFER_SIZE in changed when both arrays differ from the
> current config. It then calls mlx5e_port_manual_buffer_config() once.
> In that function the PRIO2BUFFER block runs first:
> 
> mlx5e_port_manual_buffer_config() {
>      ...
> 	if (change & MLX5E_PORT_BUFFER_PRIO2BUFFER) {
> 		...
> 		err = update_buffer_lossy(priv->mdev, max_mtu, curr_pfc_en, prio2buffer, xoff,
> 					  port_buff_cell_sz, &port_buffer, &update_buffer);
>      ...
> }
> 
> If the remap flips the lossy bit on any buffer, update_buffer_lossy()
> writes the pool config right away:
> 
> update_buffer_lossy() {
>      ...
> 	if (changed) {
> 		...
> 		err = port_update_pool_cfg(mdev, port_buffer);
>      ...
> }
> 
> When sbcam_reg is supported, port_update_pool_cfg() writes SBCM for all
> MLX5E_MAX_NETWORK_BUFFER buffers through mlx5e_port_set_sbcm(). It uses
> the new lossy bits and the old sizes.
> 
> Next, the SIZE block passes the coarser spare_buffer_size check. Then
> port_set_buffer()->port_update_shared_buffer() reaches the new condition
> and returns -EINVAL. PBMC is never written, and
> mlx5e_port_manual_buffer_config() returns before it gets here:
> 
> 	if (update_prio2buffer)
> 		err = mlx5e_port_set_priority2buffer(priv->mdev, prio2buffer);
> 
> The device is then left with SBCM pool bindings for the new
> lossy/lossless layout. PBMC still has the old lossy bits and sizes, and
> PPTB still has the old prio2buffer mapping. Nothing rolls SBCM back,
> and user space only sees -EINVAL.
> 
> This can be reached with mlnx_qos using both --prio2buffer and
> --buffer_size, as long as the remap flips a lossy bit and the requested
> headroom passes the PBMC spare check but is larger than the current
> headroom plus both pools.
> 
> The missing rollback is older than this patch, since the existing
> spare_buffer_size reject behaves the same way. However, the commit
> message says the request is refused before any register write.
> 
> Should the shared buffer admission check move ahead of
> update_buffer_lossy() in mlx5e_port_manual_buffer_config()? If not,
> could the commit message be reworded so it doesn't make that claim?
Tariq, could you please TAL here and confirm this is really net material?
(i.e. real regression impacting users)

Thanks,

Paolo
