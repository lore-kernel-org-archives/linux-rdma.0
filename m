Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796290778;
	b=RJjiJExMAs0dknhqpsn0QjrGLVdZcWZU2p333rbv78JQD/zZCtcMDbsH5xLhY/p8PijJ
	 e8RxNCCAcFzLTdxEPPBtjdhZtaGk20EwW8AvThuB91lcifs6qZfUwDyaLIUJVS8vKcNiR
	 8bBKHIGEdhv4qEmtaEh/lC9bmO82QDg38Hs7vomjktvY946aswHLVhCDv/RZdKK+vgXOm
	 w0Q24rBKq7XVJNkngogMEQuS2w50mftUFmk4vdy7UcBBBVPiAti90gbbiSYHUTdcdZdaJ
	 Kwv3Pfgc71Rvtwt9X1isRbPRp8quKKvOWNimBlINYom1ybXo3Z4bmUEdrRDh0NM1f8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796290778;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Message-ID:Date:MIME-Version:User-Agent:Subject:
	 To:Cc:References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=SWtG4tmnmOKkuKY1a18I9w950GeaPR5aSNlVf419pN4=;
	b=5kR3snjbaaDavWb2fzaGy6Rr4l59ye+y+iNOmXSjH+3wzdX78hFZU/PVm4+Mnna+Ea5u
	 25QtjLpOIOqTGwSLE9rtN3pUPHRffhajDRaFUheiRvPGHnAfTO1QjlQXpm1M3NbOyArju
	 8r6dezMryx5ZUM1b7H9fQRFudwJYVIO+MR7fzxGbunVFGJuEV1LWlitYuZChl42OUPE7D
	 BpvVAYrk6AERFsMsZM0Q7FQ2CKfc/O3IaKjn4hJVKaNrSIaYCT5H4rQVIhjT41tc8moOS
	 P6t9+vs0/6kd/aaqrJWQ+22ayF0svNB+lgf+kLYnEa7bt4HyBbv1lhDAFH+450XKDTQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=f3W3B0pp;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b="B7A/1pN0";
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5BB3C606A322
	for <linux-rdma@vger.kernel.org>; Thu,  3 Dec 2026 09:39:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5BB3C606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=f3W3B0pp;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=B7A/1pN0
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796290776;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=SWtG4tmnmOKkuKY1a18I9w950GeaPR5aSNlVf419pN4=;
	b=f3W3B0pp2hR8BDbCsD9MRiQwGpovBnv8pQHZHE/JAFNjuKrDKF5UNgGRIprdoOuCAaOg99
	ZKaILWd/JwHMCf6MydjsiOoleDQwg9lCMbsS5m2HJUlV4CNqXnKvflrI+2Ou+jaAmPtVg2
	d/Ma7TKPhd01ssH4HUwpfFkQcCukr6w=
Received: from mail-wr1-f70.google.com (mail-wr1-f70.google.com
 [209.85.221.70]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-221-EBd0c02DOm21nDyvXRM6eQ-1; Thu, 3 Dec 2026 09:39:34 +0000
X-MC-Unique: EBd0c02DOm21nDyvXRM6eQ-1
X-Mimecast-MFC-AGG-ID: EBd0c02DOm21nDyvXRM6eQ_1796290773
Received: by mail-wr1-f70.google.com with SMTP id ffacd0b85a97d-48e4d1e29f3so11890726f8f.3
        for <linux-rdma@vger.kernel.org>; Thu, 03 Dec 2026 01:39:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796290773; x=1796895573; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=SWtG4tmnmOKkuKY1a18I9w950GeaPR5aSNlVf419pN4=;
        b=B7A/1pN0BgHMADHUcb1mYTBH4Q7bsPmy79X4ECe2oBXleJdH5PlLWMBEFLdetdk7Iu
         8WoLg05unsAD9AFr7vi+Ou6vZh+wA5Y9dgtm2YU4lYwolEYD6/bE4EDNKnHbvgA51pL+
         H5k+Acmyk8LpiZfxa1vj0zy+5us5LvQ91u6V3d3OudBFycJV/Fq1ALbpoFR5XnKtSm7D
         kqL/KD7vHBruzkFBR4Md75wjPAsz1oYrK14zb5pUzqSyc7OT+Ta+BYWfR0I2dMuyc7pg
         bLrbquPkDWbhmhojfrDniK5qyWpPbZ9i0dj9eo/gb//AUrdZTImJN1V74TzBALZA6osz
         EdaA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796290773; x=1796895573;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SWtG4tmnmOKkuKY1a18I9w950GeaPR5aSNlVf419pN4=;
        b=JXGof9wy1yyvbPAu6zqP+4IGidYaX2XCvhzUW6sy8LGHmUtlxXjnW8vBcqe+TRUoJd
         UPJLii4yNmrZKQAKJ3gRYVbUykJv57V4hGTvTK9S00gXEUOAglA8hhJIODkmWIm2fr+c
         0Rp6fH1K+frRZc3ULChLxnCocQuiQrVo6iGGz/TdDfTBWJOLyAiHFDCAcRJQ7hMe7g1g
         vpMXitOQs0dEeifHGGndjJikZvhzyYDC8zFELw3YwY9oK4XhDbko9IcxFQyznV+KCoO+
         T4nnilGx8tTRBCL45PIll9SKdm5Bo/Lg8RIRa3pT51QZX9yFRazV0uEKzUX7Ce6atiwH
         LnVQ==
X-Forwarded-Encrypted: i=1; AL+hErGD2Iy+yEiFv+rJKB1kLFuenotICNIuu7IzHocWF8FCdazDrtm8TKxYY5Yc8xD43JH8bCNZRnXEknt0@vger.kernel.org
X-Gm-Message-State: APuU4Z9maOxQ3l+L8t+eUg4T6wtoB17jVXVDUXHEcR3XvbDpWUbthFcC
	fXeP7IbRBpUCVegi3A53ndO6yw7Io7TdGH9yfXIr1zvMz5kP0rckxQI9YFyAu6r7WHuwOrKzNrr
	n+lMR8hoGzYWpHhi7z48ANFGhxSRFcY5yYkGC9clYdJQEDpNJnsYaL0yefsqN9Ok=
X-Gm-Gg: AZFdTZcaCaxJfbBHyibnE4rn3Mf6qgjMV7ZdtUP7zJw8IgP0ZYOTedSD4rlCKltUExj
	ZeUwk0/XZSMUIWl8jpem53ur8DxmjWNNuTMdxnf714PonHY+gtzyOYCsgeylUAxs8iN9PiYfKUR
	kqkexpPUggHChhaTiK8DmXNSfVDPaS/7BDLZ/i2lXvR8ve/LEV4ruEAEY3QHKqByubY65LZZJVY
	Nvdt6i4IjIMQY+vmB4fdYZNb+0p5r8Dt0yd/6xItBS8qANLfcdN0V115Fln5Kc3ZZ+Nvdha4gf7
	syfgHTNpLVVjlX3XaH/ehaxBLzc31Hf6yjtJMey8ps8aG/9goRBB+eO/DoRWrjnF0+dlsOdFSal
	dImIEc3VWWX0UxRhV+jRYP/kjv1Nuzuf1Vz1k1MVIKbp/2O8Nhvkma7vkCSnj7GuZcRw6V0sxIu
	YlIgpGz5p52qYfFSE+ll42PxtHnW0NRcPM2E+yMVkNhcg=
X-Received: by 2002:a05:6000:4013:b0:4a7:d4c9:ea03 with SMTP id ffacd0b85a97d-4abaac57bb5mr78428554f8f.6.1796290773162;
        Thu, 03 Dec 2026 01:39:33 -0800 (PST)
X-Received: by 2002:a05:6000:4013:b0:4a7:d4c9:ea03 with SMTP id ffacd0b85a97d-4abaac57bb5mr78428487f8f.6.1796290772679;
        Thu, 03 Dec 2026 01:39:32 -0800 (PST)
Received: from [192.168.88.30] (ip231-128-192-82.pool-bba.aruba.it. [82.192.128.231])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4b70c05b9desm59285875f8f.54.2026.12.03.01.39.31
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 01:39:32 -0800 (PST)
Message-ID: <c3a29edf-72c1-40a7-b05e-77fb15b2ce99@redhat.com>
Date: Thu, 3 Dec 2026 10:39:30 +0100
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
Subject: Re: [PATCH net] net/mlx5e: psp: Fix stack info leak in PSP device
 stats
To: Tariq Toukan <tariqt@nvidia.com>, Andrew Lunn <andrew+netdev@lunn.ch>,
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, netdev@vger.kernel.org,
 Willem de Bruijn <willemb@google.com>
Cc: Aleksandr Loktionov <aleksandr.loktionov@intel.com>,
 Boris Pismenny <borisp@nvidia.com>, Cosmin Ratiu <cratiu@nvidia.com>,
 Daniel Zahka <daniel.zahka@gmail.com>, Dragos Tatulea <dtatulea@nvidia.com>,
 Gal Pressman <gal@nvidia.com>, Leon Romanovsky <leon@kernel.org>,
 linux-rdma@vger.kernel.org, Mark Bloch <mbloch@nvidia.com>,
 Raed Salem <raeds@nvidia.com>, Rahul Rameshbabu <rrameshbabu@nvidia.com>,
 Saeed Mahameed <saeedm@nvidia.com>
References: <20261126211115.767481-1-tariqt@nvidia.com>
Content-Language: en-US
From: Paolo Abeni <pabeni@redhat.com>
In-Reply-To: <20261126211115.767481-1-tariqt@nvidia.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 11/26/26 22:11, Tariq Toukan wrote:
> mlx5e_psp_get_stats() reads the PSP flow counters into an uninitialized
> on-stack struct. mlx5e_accel_psp_fs_get_stats_fill() ignores the
> mlx5_fc_query() return value, and a failed query, e.g. -ENOLINK when the
> device is in internal error state, leaves the counter fields unset. The
> uninitialized stack values are then reported to user space through the
> PSP get-stats netlink command.
> 
> Zero-initialize the struct, so the counters of a failed query read 0.
> 
> Fixes: b1346219e535 ("net/mlx5e: Add PSP stats support for Rx/Tx flows")
> Signed-off-by: Tariq Toukan <tariqt@nvidia.com>
> Reviewed-by: Cosmin Ratiu <cratiu@nvidia.com>
Since it's broken from day 1, and it's not critical, this is IMHO net-next
material at this point of the cycle.

/P
