Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797794517;
	b=T8AlVuVECI/RdCDECGbagy6CSFlMvB9MgKwm9huQH+eUSi1fsRZ/RVOSEsX9taCm/Yk0
	 mlivoSTW43CxRhyjs4FUH5QwZy8uiY2uxqD/ta9NqovzMyknBT/4SuByHs7qA+L2uwKnf
	 WmDr1iqxs0MVnIG5aBihxqCjpu93z/a6LhMjfJNh3HWRCXFCObfOa0P2Qb/ync+EXaW4A
	 U5vHX8nTl68Kb4kfcDiascb5WJ2FP8ZLkR/HMVcT9md77V7PnqH8tWs1y5GLdg9hFHu15
	 OTYRGxmayQJgbz9WVBI7WFDN15RDDvb5nuV3ArtcSpFMrHYG7GiXjFrPH9LYYP0B59A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797794517;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=krP1FbEXqnw0cjBfmqAncjDuRfKRUwqvt0Q2WLmRSAw=;
	b=MLm38MfEMPdlxp/5rQyd53uCA05ITceGsDLzJhEs6Kyiz5+WmmE94eSQKQ5RAjVk727L
	 ivIK9nDaESWg4A7oZtt+xd892irQPEMIc2ccyin9uR8idIRVmJxkxFB+vqV/oRZd2y7Xe
	 0iOuHjc1jACFmQVRY3wtvVooh3gE6v/NBRsKBw2T2KWHEHVg+EmB/UIO0M6uMKjj65Ley
	 4AwG9ZKwKokaM8erIqsRN4fhGQ7qG6uNNZdhzenMBMkiV//se6smTLIT2E/loBDRgEgP4
	 ahuCSNFEZmlV573huZZA2dmVcd2tgCczOZRNoitw+Xq+UQm0ESIlRsgn9QlYUow/5ng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=k90ZCOeW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60E3F606A31A
	for <linux-rdma@vger.kernel.org>; Sun, 20 Dec 2026 19:21:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=k90ZCOeW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5BC011F000D9;
	Sun, 20 Dec 2026 19:21:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797794517;
	bh=krP1FbEXqnw0cjBfmqAncjDuRfKRUwqvt0Q2WLmRSAw=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=k90ZCOeWrkOQga4/VqrcJDn3MAw/ahZ/urcid2YDA+l6l6HIO7DDi9tf7x0Biws/m
	 beoTg+j+v8wMtqNUY2VdiuFMbKqfELvj+jKZRLxpuIvObEpkVuFQNydnCEEPG9lJr5
	 a6xz5LEmXKCz97ogu4JBl+vLK83MMDFiSGE2iFewMQA7Z6J+3aXFLK7Z/a/rwEMaC8
	 aIj5iAbF9v6I3cpw6mLhXKoJYAJZyX2jSuzX5uyJPgETcWRIh/Re03ZJXzTo90eK6H
	 RIxmL1Hz5jCKSnI2kXfa6QTJNFVuC8lvPDr+LnGPIhS2lcuat3tU9bATbFisv5twIk
	 EhR71kvNUIhpg==
Date: Sun, 20 Dec 2026 21:21:52 +0200
From: Leon Romanovsky <leon@kernel.org>
To: Sanghyun Park <z2ad0nam@gmail.com>
Cc: Jason Gunthorpe <jgg@ziepe.ca>, linux-rdma@vger.kernel.org
Subject: Re: [PATCH rdma-rc v2] RDMA/ipoib: Check that a new child's parent
 is an IPoIB device
Message-ID: <20261220192152.GI21659@unreal>
References: <20261217125121.GW32164@unreal>
 <20261217221656.129049-1-z2ad0nam@gmail.com>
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
In-Reply-To: <20261217221656.129049-1-z2ad0nam@gmail.com>

On Fri, Dec 18, 2026 at 07:16:56AM +0900, Sanghyun Park wrote:
> ipoib_new_child_link() only checks that the IFLA_LINK device has type
> ARPHRD_INFINIBAND before it treats the device's private data as struct
> ipoib_dev_priv. The type alone does not identify an IPoIB device: a TUN
> device can be given any link type with TUNSETLINK, and a bonding master
> takes the type of its slaves.

The fix in the TUN code prevents changing the link type to an
unsupported IB type.
https://lore.kernel.org/netdev/20261210013223.3467998-2-jamesburton@meta.com/

Thanks
