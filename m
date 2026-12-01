Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796127534;
	b=B3poLe8RPzzEzhrHBk8NFU3NKOtXlH2TJJJplHfOmKTlU4ELQT7dwycJulxQSrXmfhH8
	 WOYdA87DcyzyUOxOHLpcwrA14XGj36EdA0oAjeFrltuFH7rQ8ilIOf+EsJZH4CjOg2jYU
	 pzPDZeA9VpBFHftyRPONuQKuP9y1Dfh5detpEuG/rbgaJ0h9yVsq1QgUj2OPL6Do3Jqlu
	 o/511/A/xJZk7fPxWCNN86vTWqhWd7Z7FgCPG1U1VOvd1EnFr3DoAbmivn0nkDWTly9u4
	 5QonhBNQQvTC5u8hNHeMdjQ1zI3NRH/aSMmuWyVBo8DSarqM6cDCpy2mHlUZ4alA9Yg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796127534;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Message-ID:Date:MIME-Version:User-Agent:Subject:
	 To:Cc:References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=kaCWkPSegj+y4F7N9muT5kiKkv5yHGCsnte3MKCiHsQ=;
	b=UDEfqO3wXKj7f3Kz+sF/Tq7hGg59e65ha8zhtuEIsRy1QFwbtKRUerojEue24Q+kRe1g
	 oVzsw0/bPpFNtaEgAsfxqtbh4bqZT7OFbIZMu6Eo/cvmmBYWj4fCVRmhxECdSenee3oVQ
	 K7eF1J3U+IZceAcUEQpwkuQsxuHxvYbD8I6fIBiqEfiCLrh7b5DTglsKFdFLmgneGcekg
	 jjzTFy6kgDG0bezDr8VkF3n3si5yFw0G8u5Yojp7I/yqyo/Tn9zxqNQ9ZwFbX9t/tlP5n
	 C+xk9M9p9HB/sYhk2DOD2tbuReeFYMJH6nSXGl/br6hyA7S5NUL4YwxfmZ32FmU138Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=K8SBNbLR;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=T1mwx07a;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38006606A325
	for <linux-rdma@vger.kernel.org>; Tue,  1 Dec 2026 12:18:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 38006606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=K8SBNbLR;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=T1mwx07a
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796127533;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=kaCWkPSegj+y4F7N9muT5kiKkv5yHGCsnte3MKCiHsQ=;
	b=K8SBNbLRPaqjDBU1ASystY6TZJZWkWNptUCpt2NRRhKOPpgoZa31LDexsnhkzqYdyUj6cn
	qGwE1rrz27FHBtgFTdNwF/zDhnTIA9xJgoJDo0OCWnnGj3a5hCLvqXQ2ge5dmU3yUQ5kyg
	4JKIfPnBDkZRDZXCUI6Cdfacd9QiKmU=
Received: from mail-wm1-f72.google.com (mail-wm1-f72.google.com
 [209.85.128.72]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-115-qVkRLVMFODSWFblcH8nndQ-1; Tue, 1 Dec 2026 12:18:51 +0000
X-MC-Unique: qVkRLVMFODSWFblcH8nndQ-1
X-Mimecast-MFC-AGG-ID: qVkRLVMFODSWFblcH8nndQ_1796127530
Received: by mail-wm1-f72.google.com with SMTP id 5b1f17b1804b1-49953abe51fso84342125e9.1
        for <linux-rdma@vger.kernel.org>; Tue, 01 Dec 2026 04:18:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796127530; x=1796732330; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kaCWkPSegj+y4F7N9muT5kiKkv5yHGCsnte3MKCiHsQ=;
        b=T1mwx07aseDl0ZPQzDOu7Gofgqzx4A5bpdth89DXCmSe2SARjMpFbsIA2SPksnq8bH
         IuVLlQpQ4s8AKbrNnPs9oVTPuBL1oLqezs6lMMHAybePePsfWbPY+87K9VveFz5A7WHb
         QZwtbn5QlMIcv062SSRzalgfOObAcX5h82w6oXg05owwoXM2PFxlwGZ08b19YVutZCvS
         dlzdPplYgbF0Tj0T1iLnr6Ocekyd9CMVckjUvfEOyipQZLfqBua298jbxZLCI7hSCkzD
         UIuqQlRZ/icPBt+w4aniaMXOdMh2S11HC1Hy3Xmf2kN6sbxJZ6MyL3nTW7ihyISPM1cM
         890Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796127530; x=1796732330;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kaCWkPSegj+y4F7N9muT5kiKkv5yHGCsnte3MKCiHsQ=;
        b=zueoi++/TkotaOjuOtCuVVa63mUj6T8tY6ZeFJayzfCfTLD0FtY8wfGHDybiqBWTah
         /4pGuEyMjTErEq3D5zVc/wfbl+VSpvj4GoByFPdkpgqeue09iZhTGcvopKKgXG9Q67iZ
         HiK5rMiwpyHmhjTZwBF2W6nNbh0GiW+EgABT5veTNxa0kndwYmjA6Os1mQT5UUVm/9Wf
         WrBTuqtsV+AnycnZunrECTq80qrd8mSyiZsbPBSENT4cCTP2+nePGl5Rjawq5Guwp12p
         ft5DGxsZE3UJEUnIEyBPR7/a7ivWV48JBpRuWjKXo+uguLsL6HzNZOcFjfO0hQgAk5tR
         Lx1w==
X-Forwarded-Encrypted: i=1; AL+hErFftYlRefOgRF1PCmSaDMtNcZ+5NfA1dk1aZvYn1swhx5oDiSPQ5CddtgsdZksld/TlcTH2Wv3O8CIo@vger.kernel.org
X-Gm-Message-State: APuU4Z+lfrMtKJqza79W9H8/9y4U0DJFOM+w+PYh6dTFKFnEWPVztPyi
	6t8s1zbcfSB5FVZRkGD4wjTCnVpJ+4psrCofcgREORl2OA+r9BXWkMmNXC2Xg/RaYEanhA6GyZ1
	148iaTsX/ni+YTo1a8aa0/fbZT61cfj3DcLqoZ1y80qhCCfJoUyTbCsTf9DtYvrA=
X-Gm-Gg: AZFdTZeJqZeiPR9xcdcI677+IBYqVLG4lY6bxtHFKNC3G0p4gbP23yfkqycP3LvvIYB
	CYv0rbtsiMeXM/bLtx/PrGaw7iUr0HSQcZouNCV6oMpY1SYZeWO/GPCLYDkroDhBkYONu8PQpA9
	VRLa4dLEXC6x1yv/k0lomlWRueBjy142WWk162K5apulLA46nxE/LMVLJtmvXCNsBY2dDBgh/sf
	qtqfr62ZSIvocgQxarJRIES55Jm6lLCxF9ZOFPqNX8EvscRAx4S9aaqyMxBOdPsPwHdvQyeSOyV
	a1lxC1q9yw7L+q5okx7+t5wBcpS1VTfKlb5hwvJLzVfJgP1wY3iqA01RMULeuZaIsX89+lxiYA/
	xURPlAP2dby4CJMbEpl5b5Xzp5mhPl2dNM8dbs6IAYbL8tVRMysMH0cS5yFUkRiN1kMfcc/Wu/M
	7osJVzNgnrm5p8zEeTolchHH+cXO95bD9E1xgCsolD1tQ=
X-Received: by 2002:a05:600c:3b98:b0:4bb:7033:c92f with SMTP id 5b1f17b1804b1-4bb88826810mr730169175e9.11.1796127530074;
        Tue, 01 Dec 2026 04:18:50 -0800 (PST)
X-Received: by 2002:a05:600c:3b98:b0:4bb:7033:c92f with SMTP id 5b1f17b1804b1-4bb88826810mr730168595e9.11.1796127529677;
        Tue, 01 Dec 2026 04:18:49 -0800 (PST)
Received: from [192.168.88.30] (ip231-128-192-82.pool-bba.aruba.it. [82.192.128.231])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bba6a0d65fsm531105825e9.3.2026.12.01.04.18.48
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 04:18:49 -0800 (PST)
Message-ID: <f6c351cb-73a4-48f8-8df7-673f2a150dc6@redhat.com>
Date: Tue, 1 Dec 2026 13:18:48 +0100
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
Subject: Re: [PATCH net-next v3] net: mlx5: Allow police as the last action of
 a TC rule
To: Mohsin Bashir <mohsin.bashr@gmail.com>, netdev@vger.kernel.org
Cc: saeedm@nvidia.com, leon@kernel.org, tariqt@nvidia.com, mbloch@nvidia.com,
 cjubran@nvidia.com, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, linux-rdma@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <20261124220251.776944-1-mohsin.bashr@gmail.com>
Content-Language: en-US
From: Paolo Abeni <pabeni@redhat.com>
In-Reply-To: <20261124220251.776944-1-mohsin.bashr@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 11/24/26 23:02, Mohsin Bashir wrote:
> From: Mohsin Bashir <hmohsin@meta.com>
> 
> In switchdev mode, mlx5 does not offload a rule where police is the last
> action, although TC needs no other action for such a rule. The upcoming
> selftest series relies on these rules. With nothing after police, the
> police result alone decides where the packet goes, so each result must
> be offloaded as TC executes it. The driver does not do that today. An ok
> result is handled as pipe and runs the actions after police, a pipe
> result always returns to the post action table, and a jump is counted
> from police while TC counts it from the start of the action list. A rate
> police is also rejected by verify_attr_actions(), as its forward to the
> post meter table is added only after the check.
> 
> Make the offloaded rule behave as it does in TC. An ok result ends
> processing in TC. A pipe result does the same when police is the last
> action. Send both to the end of the TC chains as the driver already does
> for gact ok. For jump, offload only the simple case where police is the
> first action and the skipped actions are all drop or all ok. Reject the
> rest. Existing rules where police is followed by other actions also
> change. An ok result now accepts the packet instead of running those
> actions. Finally set the forward to the post meter table while parsing
> police. This is already done for police with mtu and lets a police-only
> rule pass verify_attr_actions().
> 
> Tested on a ConnectX-7 in switchdev mode with the commands below. The
> hardware drop counter showed that the rules are offloaded and limit the
> traffic to the configured rate, that the second police only sees the
> packets conforming to the first, and that the jump lands on its target.
> 
>    tc filter add dev eth0 ingress pref 100 protocol ipv6 flower skip_sw \
>      ip_proto udp dst_port 5201 \
>      action police rate 100mbit burst 1m conform-exceed drop/ok
> 
>    tc filter add dev eth0 ingress pref 100 protocol ipv6 flower skip_sw \
>      ip_proto udp dst_port 5201 \
>      action police rate 200mbit burst 1m conform-exceed drop/pipe \
>      action police rate 100mbit burst 1m conform-exceed drop/pipe
> 
>    tc filter add dev eth0 ingress pref 100 protocol ipv6 flower skip_sw \
>      ip_proto udp dst_port 5201 \
>      action police rate 100mbit burst 1m conform-exceed drop / jump 2 \
>      action drop action ok
> 
> Cc: Carolina Jubran <cjubran@nvidia.com>
> Signed-off-by: Mohsin Bashir <hmohsin@meta.com>
@nvidia: could you please TAL here?

Thanks,

Paolo
