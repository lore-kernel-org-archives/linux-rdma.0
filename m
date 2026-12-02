Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.219
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796231517;
	b=Y1WT2Vfa2P1gR3v+7HDrhD5omlN4fffkc2CVa5TVGb5OxLmYOhQuI7a3An9TBvP2clvt
	 OshOt58NUvtHdSWxVlw1rWPeM6Ls8JY8tv17iQ5c5itzltD9VGl1GErKHRLuoS9tep/Us
	 JEIMxuFEsJqS3xaFEENTJ4hkX3k0CyoQ8hHii6DxpckdaHZRx0sGNsE5E2EW/TGkXNXNm
	 0+oxC5n9sg+mkGGGoY13P9luymFcvU4TnEN/TZmANHbvdbCa4Aw3Zz+hQgns8fmqAYtqD
	 L5ZDupTko+f9MavBUsjBqweerUhtyT7rocecGn5a6TGf4Xx+P6iFG6iQoKlRLAdasuw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796231517;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:Content-Language:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=7wNT8wkbq4UvYwJrzXcCTzc5eFMPmlrkxyKN4AzwnMA=;
	b=QQ+OGECUIG45l46946KLw+Q/bbSfkuxutmjRryoqGOVuHZzTsCqX/D0+aHBSjoYWsuaA
	 BnC9VInozMEMjbfOGc/UeyGoRf7Blj/h0zaa8th33VrAkBhgouorPQU1oUXe2PekWOU8l
	 gjuDBxFww9DvGarTEgJQ9pduvvDwJVjN2FJb3jDPKKYYVJOsPpZVe5UXav08eXQwd1pl2
	 ThbslGYZL0XLFr0YrJL2DXuyUzlYeoqSOSABLXqTM2lOO/TKWOAIOYd+38p5JK+bD/XZD
	 7sft63+tjbk6osoESiaTfQ4iLaMibyI1YbnjJ8qyjt75xVPrdmT40BnNO2zEAgukAUg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=Sc5Pb4tz;
	arc=none smtp.remote-ip=91.218.175.219
Received: from mta0.migadu.com (out-219.mta0.migadu.com [91.218.175.219])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80FF3606A31A
	for <linux-rdma@vger.kernel.org>; Wed,  2 Dec 2026 17:11:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 80FF3606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=Sc5Pb4tz
X-Envelope-To: linux-rdma@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=jXTRVo1NaoGAcfmwkfMvVShDu+4NnAvyaU+6DkyFnYk=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796231514; v=1; x=1796836314;
 b=Sc5Pb4tzdaLEFDFFeysXL++umC8xuOOk/oaV7BKmNOpH4DAg1lYmJKmfyD2mBAotdwK3Olvk
 yfGltku0FrhqoygBzgLXpVGYUBIGUDJ1l9HfqsOz3flpjj/Y8WQNVESKBKQ6ANOftOs5qL+c8sh
 u2GpAtaqFAPyUSvxqIcBH1gQ=
X-Envelope-To: linux-rdma@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 5d1ae85e59d8f4f8;
	Wed, 02 Dec 2026 17:11:54 +0000
X-Mizu-Trace-ID: 5d1ae85e59d8f4f8
X-Migadu-Flow: FLOW_OUT
Message-ID: <2b274930-4472-4cfd-974b-515d54957fa0@linux.dev>
Date: Wed, 2 Dec 2026 19:11:52 +0200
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
Subject: Re: [PATCH for-next] RDMA/efa: Report device node description
To: Michael Margolin <mrgolin@amazon.com>, jgg@nvidia.com, leon@kernel.org,
 linux-rdma@vger.kernel.org
Cc: sleybo@amazon.com, matua@amazon.com, Yonatan Nachum <ynachum@amazon.com>
References: <20261202164210.4904-1-mrgolin@amazon.com>
From: Gal Pressman <gal.pressman@linux.dev>
Content-Language: en-US
In-Reply-To: <20261202164210.4904-1-mrgolin@amazon.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 02/12/2026 18:42, Michael Margolin wrote:
> +int efa_com_get_node_desc(struct efa_com_dev *edev,
> +			  struct efa_com_get_node_desc_result *result)
> +{
> +	struct efa_admin_get_feature_resp resp;
> +	struct efa_admin_feature_node_desc *nd;
> +	u32 buf_size = sizeof(*nd);
> +	dma_addr_t nd_dma;
> +	int err;
> +
> +	BUILD_BUG_ON(sizeof(nd->node_desc) > sizeof(result->node_desc));
> +
> +	nd = dma_alloc_coherent(edev->dmadev, buf_size, &nd_dma, GFP_KERNEL);
> +	if (!nd)
> +		return -ENOMEM;
> +
> +	err = efa_com_get_feature_ex(edev, &resp, EFA_ADMIN_NODE_DESC, nd_dma,
> +				     buf_size);

Surprising it's the first usage of the control buffer and it actually
works. Is it needed because there's no room in the command response?
