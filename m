Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.30.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796864821;
	b=r5XjkVaeZzAc1n7NWlxaDtg8bXDgxKgQCXF0D2CdhIPuNYPCDS3g0l5fvuOHp7yEkJL0
	 pY+7gnzeWLM4Az4HKEouDQymF8qpFlJzW+nhMZAsJLyMFnrJOLKd8Sn5VF7xkrIwdWnC7
	 PtKAZjaMOEV41V8xdqTjrlkYcni0ySYpjKX/Y5Ld+zaIr24yiK8ymeqvtH88x6uHkhqII
	 kvbhU6vlg0nxITx/l1eRDxC/8VFy/Vdzsd0q/DHsEvpsZC/PejvGrfHFnPsWMIrwP/Sx2
	 hS5PDnP/nSosmS/v2MlQMMbB+vq5xHSZG2p8fgAS2HWFMxbBZGrKmRoBGllRxOaJbBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796864821;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:Date:From:To:
	 Cc:Subject:Message-ID:Reply-To:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=ckmIr0W07JWCllgmNo5b4JO4RwsgRhMmutQ3vsohCwQ=;
	b=Y3q5iiLj5t575CsuVU58dOwqkXPwTeVUqz6OZBJ+D3ANtQVp1vpmpUZgfPoJ2ZvAHJ5H
	 4RuDpHumf1dVCXPFjte27rZKHZy6WRp6M/Wnh5/wSjUJCAFhLPi9S/THDR3mRfVObYlvn
	 YF4lIH7ICgVTL4dxTmLv/joal1LKzWqG4UG5iVQKr6P8cVWuV01ry9XFRUd0IeM3CBjis
	 62uuY7xe6aYnV01/n7zD4X7Shlu4qINrYiL5KzUtcbqziBXhb455yFkJpE7mrB52mFpKg
	 qKwxI4D+HpGAUh5be4DQkpGiI9IDz0tpq7968NBkR8rnAtY4UcWEyZVA7o4XsMG8xsA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.alibaba.com;
	spf=pass smtp.mailfrom=linux.alibaba.com;
	dkim=pass header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b="t0N/OiQj";
	arc=none smtp.remote-ip=115.124.30.124
Received: from out30-124.freemail.mail.aliyun.com (out30-124.freemail.mail.aliyun.com [115.124.30.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC741606A31A;
	Thu, 10 Dec 2026 01:06:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BC741606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=t0N/OiQj
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1796864817; h=Date:From:To:Subject:Message-ID:MIME-Version:Content-Type;
	bh=ckmIr0W07JWCllgmNo5b4JO4RwsgRhMmutQ3vsohCwQ=;
	b=t0N/OiQjOkVS5u4phCv3oWsq/F1dVSZfs/Ji4j6pUMPqtpK2Oo0/sMbQGWIhPu/1pIFVzK6alcESyX/Nyj6S9NWE2ugTRMwXJnh4T7oE5eRnl+AtRYEKuHpCNftP32d/mrc/3eZU+/Jn53LW6CAmEFlXSCdtBOOB1IRM9DLJD4E=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R491e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033071064103;MF=dust.li@linux.alibaba.com;NM=1;PH=DS;RN=16;SR=0;TI=SMTPD_---0XGuvTYw_1796864816;
Received: from localhost(mailfrom:dust.li@linux.alibaba.com fp:SMTPD_---0XGuvTYw_1796864816 cluster:ay36)
          by smtp.aliyun-inc.com;
          Thu, 10 Dec 2026 09:06:56 +0800
Date: Thu, 10 Dec 2026 09:06:56 +0800
From: Dust Li <dust.li@linux.alibaba.com>
To: shyckless@gmail.com, mjambigi@linux.ibm.com, sidraya@linux.ibm.com,
	alibuda@linux.alibaba.com
Cc: linux-s390@vger.kernel.org, tonylu@linux.alibaba.com, pabeni@redhat.com,
	kuba@kernel.org, guwen@linux.alibaba.com, netdev@vger.kernel.org,
	linux-rdma@vger.kernel.org, willemb@google.com, vulab@iscas.ac.cn,
	edumazet@kernel.org, horms@kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH net v3] net/smc: deregister the MR when SG mapping fails
Message-ID: <axn7MBYv4Nu0V5ww@linux.alibaba.com>
Reply-To: dust.li@linux.alibaba.com
References: <20261209-smc-mr-v3-1-4247938e81eb@gmail.com>
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261209-smc-mr-v3-1-4247938e81eb@gmail.com>

On 2026-12-09 15:23:56, Suyuan Wang via B4 Relay wrote:
>From: Wentao Liang <vulab@iscas.ac.cn>
>
>When smc_ib_map_mr_sg() maps fewer entries than the SG table holds,
>smc_ib_get_memory_region() returns -EINVAL with the memory region
>still allocated and its pointer left in buf_slot->mr[link_idx].
>The caller only undoes the DMA mapping and frees the SG table, and
>because buf_desc->is_map_ib[] is set only after this function
>succeeds, smcr_buf_unmap_link() later skips the buffer.  Both the
>MR and the pd->usecnt reference taken by ib_alloc_mr() are lost.
>
>The stale pointer is also harmful: a retry takes the "already done"
>shortcut and treats a memory region that was never mapped as valid.
>
>Have smc_ib_map_mr_sg() check for a full mapping itself and return 0
>or -EINVAL, as smc_ib_buf_map_sg() does for the DMA mapping, and
>deregister the memory region and clear the slot in
>smc_ib_get_memory_region() when it fails.
>
>Found by code inspection. It has not been seen triggered.
>
>[Suyuan: let smc_ib_map_mr_sg() check for a full mapping, as Dust
>suggested]
>
>Fixes: 897e1c245773 ("net/smc: use separate memory regions for RMBs")
>Cc: stable@vger.kernel.org
>Signed-off-by: Wentao Liang <vulab@iscas.ac.cn>
>Signed-off-by: Suyuan Wang <stevewong@hust.edu.cn>

Reviewed-by: Dust Li <dust.li@linux.alibaba.com>

Best regards,
Dust

