Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796153781;
	b=QbjFXje8llLOUBocgT4MqqCE+67+puYDFmsrM3ioIjjoeuKHBvTb7tK5djZnulC8MJho
	 Kln7SaVh/BuHI/Jd0dEnobNtPud0d1JBM0am5qb0hIcTE04qycmRLG6/eF6SLbfLL5gzu
	 ZFbrpXBZC4VoEWhG18miHclWIME1JCNpCl/fUAVSV4r4vokuYJUbpAuxoCtmWq6OByR9V
	 frEpbljDlgc3R/H5Yx6mU4ywon0a/mNQMP1+RchULV7siA8O7oA/3F3bptmziDSKYRSSj
	 M7A+/7oY/qq/epJ0Ztr+sTY8gIBZO4UbG8SumDSY1CWSqbNRPEGVrx9E/mHfzVAUkqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796153781;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=aBA1nthABK7aW05lYdIkgtcWSr8LjATYfSvUejtrrlk=;
	b=vVyLLMJ/qPu5FDlZXunKYiWFomdOmbgrujEJGcuLaKXALDYaxv8OCdgUZqM4l/mQAJA3
	 MlI5uDafSL5TJOLjJ18bihaI6/mJ0WsROlkuMSH3A0qV4y+C98hZoi0UQrdO2jx5ddEih
	 B6jsgj50v7Qfg7VqkqUIUlKt4OqeM/lXK86lLkPqsUWourtxTVYfxS4lPNBoyJkXJdiaN
	 Cj6ae5Zl3/igqKUML4VyV7OOMZqmqw8i3oHg/keG+egoMo3R/Q7Ct2Jh0VFxZ9KSFrrGf
	 uHJK9mbSkJ0RLoXrVpgAj3pbG6CCkN4MNpGaM1Ji5OhvrhO8dDAZ+3ExmhRMta6KXpA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=ziepe.ca;
	spf=pass smtp.mailfrom=ziepe.ca;
	dkim=pass header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=jpvR6A5c;
	arc=none smtp.remote-ip=209.85.219.49
Received: from mail-qv1-f49.google.com (mail-qv1-f49.google.com [209.85.219.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9B8C606A325
	for <linux-rdma@vger.kernel.org>; Tue,  1 Dec 2026 19:36:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D9B8C606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=ziepe.ca
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ziepe.ca
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=jpvR6A5c
Received: by mail-qv1-f49.google.com with SMTP id 6a1803df08f44-92125687442so118163086d6.2
        for <linux-rdma@vger.kernel.org>; Tue, 01 Dec 2026 11:36:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ziepe.ca; s=google; t=1796153780; x=1796758580; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=aBA1nthABK7aW05lYdIkgtcWSr8LjATYfSvUejtrrlk=;
        b=jpvR6A5cmn11AcPocf7Hg/o/kyGTTFPSpFQvRKCXSjbezWXiasmCPnTJ2dsLtLJuIM
         03rf6kFkkek+3rGID+lTN6tkMJvbAhuaiGokmugtFl9XEW0u7t7GANy1I+pj06U9CCos
         /2t1q1lX9MYRZ42geWq177ffgTFOJq7RAyQnecSE8KbNzPB8ge6A6SdaXw5Rw3VFMDCc
         i4n1jjMMfeZsRKpjMQ1MP+6+Zr2JNqf/cks+NmNMNdtLAvVYImbxR8mINyIeRa8/8q2u
         Nu6ukML5O318OGMbdG/PwrNx4I2b6oGR3W9H8m7r9xwGgDk5bZZTIzAFBmY9RwO0bpXK
         cKZA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796153780; x=1796758580;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=aBA1nthABK7aW05lYdIkgtcWSr8LjATYfSvUejtrrlk=;
        b=XAfsTWr5nwYCPDmY3WPeOgeUk4AfOXIz5z6b/ovbIawoGQI6CyJKsFfhvupmpXOlII
         loOnn3rbVO/A7jtGV1hucKpw0Xw+FlE74wO9RWhg4kuHoUPI/aX+qvCsaAqqnR1yQWJZ
         +T34h7IDV5mdVGmbuFNnwMUfIIyxYVjtLpqye7GA1NbY0nPHC+ecumI/6bk1SflVJsQk
         7XAA/YOdZjsGRV90v1sMI1jerkIEelfbZa8Dg3sS78ki1CUOaRTcpahR6nHlcKPnHr7S
         23CSg27I1jQuqMLnsE8vHDSbqO03URlY75vuZ43eS+ioaxqT8X3lUFWWAHEZN1payf5f
         igxQ==
X-Forwarded-Encrypted: i=1; AL+hErFSiZNBSCFFKD+uqmE+HP1dM26d/XCldrSJ8mKSvd6LNcn/EO16ChoKJ754At1kJ0rFxrMlVLoAkEP5@vger.kernel.org
X-Gm-Message-State: APuU4Z/cmEtMFOv5PTrdAP5OfA0cKsAN5nPBtNq5UZzxOZD/qYbwbTF0
	UiYG4aRIIIwT2tHY6l+gNAVLNRKlosEoqA6GrnKEGuZqvgKq8rHIwlE8tAZlI7ra7iA=
X-Gm-Gg: AZFdTZfREY10BSAeFuVoWiO1QBzpmsWNcyXdlDsh+0sNVIWtzGRNJ/caS9zV1njzlsF
	4pZT8R5LiJK2wPluwbJPmgjkaDYNfOzj5Hu6I8rXWl6CkEmOTux4kESMRhsNC+lxxGXwmWRXs2b
	pnHHS8ghtJY+utJ6ZF9uZrVz3KL8Q6f9rrDYJFqs1yRjmui/F7XetyBTeLrx8w5I+ny+r3nP//Z
	LWnp2rkGT4xjzF6lEpKX2CVGUic8aBymtEDXw9Wjgyg3UH5z8FCUjZZv8CtQdNoMNHVvu/2+0Hw
	1+qFxe73wGid5X7eee3RELdihsHwydU+BipFVSSe2PkalxoGoF/u/YhaBhOs9s99TFDiCJKqblL
	BKde+FDIP21Nlm73IERLr696ZU8Jz52xnjVfRakKqEZ9NThYgeF8b2kPbNYsRQcpBgmuwnq3FBF
	gb9eTfGaDzzvbNabIw7pKNYp7kgR8rolz1kJD+5NzEksrcyKFl9JgYnTXBvbC2W/NaJJg1yvxtW
	2cdeLdRg8sM6bxM05Bu/Slvg2qAgksM/pcKhHBK5iPw4Uc/ATuCy1aU0Z3fi0TRATvYTtjmsugw
	FsuXQzUuCo0BCqRkpEFP141kmg==
X-Received: by 2002:a05:622a:5517:b0:537:deab:afe0 with SMTP id d75a77b69052e-55d768a487bmr678441201cf.10.1796153779786;
        Tue, 01 Dec 2026 11:36:19 -0800 (PST)
Received: from ziepe.ca ([142.177.118.84])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-92134a0f5d7sm331829626d6.37.2026.12.01.11.36.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 11:36:19 -0800 (PST)
Received: from jgg by wakko with local (Exim 4.97)
	(envelope-from <jgg@ziepe.ca>)
	id 1xYTeE-00000001Xfw-3NeK;
	Tue, 01 Dec 2026 15:36:18 -0400
Date: Tue, 1 Dec 2026 15:36:18 -0400
From: Jason Gunthorpe <jgg@ziepe.ca>
To: Abhijit Gangurde <abhijit.gangurde@amd.com>
Cc: leon@kernel.org, allen.hubbe@amd.com, nikhil.agarwal@amd.com,
	linux-rdma@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [for-next v3 2/3] RDMA/ionic: Accept CQ ring buffers as ioctl
 umem attributes
Message-ID: <20261201193618.GA351887@ziepe.ca>
References: <20261127040832.16908-1-abhijit.gangurde@amd.com>
 <20261127040832.16908-3-abhijit.gangurde@amd.com>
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
In-Reply-To: <20261127040832.16908-3-abhijit.gangurde@amd.com>

On Fri, Nov 27, 2026 at 09:38:31AM +0530, Abhijit Gangurde wrote:
> +static int ionic_cq_get_user_umem(struct ionic_ibdev *dev, struct ionic_cq *cq,
> +				  const struct ionic_qdesc *req_cq,
> +				  const struct uverbs_attr_bundle *attrs,
> +				  int udma_idx)
> +{
> +	struct ib_umem_dmabuf *umem_dmabuf;
> +	struct ib_uverbs_buffer_desc desc;
> +	struct ib_umem *umem;
> +	u16 attr_id;
> +	int rc;
> +
> +	if (udma_idx < 0 || udma_idx >= ARRAY_SIZE(ionic_cq_buf_attrs))
> +		return -EINVAL;
> +
> +	attr_id = ionic_cq_buf_attrs[udma_idx];
> +	if (attrs && uverbs_attr_is_valid(attrs, attr_id)) {
> +		rc = uverbs_get_buffer_desc(attrs, attr_id, &desc);
> +		if (rc)
> +			return rc;
> +
> +		if (desc.length < req_cq->size)
> +			return -EINVAL;
> +
> +		if (desc.type == IB_UVERBS_BUFFER_TYPE_DMABUF) {

No other driver is touching this IB_UVERBS_BUFFER_TYPE_DMABUF and yet
they support DMABUF, why is this touching internal info?

It was supposed to be generic, you get a desc and then you map
it. Driver doesn't care what is in the desc.

Jason
