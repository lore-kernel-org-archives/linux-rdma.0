Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796182174;
	b=HpBIIoxxUiZnmRjazolsktBBGfUR0lK+gX8RSAVbbw3MtFrQ30U8hllT7NWBn2Ox1yBM
	 XUMtHVCKuvvJmMlwsAXSw4b49eJjc90UllKArXX2lABLoHfc0o9S6UvcUDq8j3seX94xV
	 lrIb24w6Uib39U3vvwMIbMqHdHIEWF71j3UrroC2e0Tg58H9TNS82u68FAIZ/Bal53xbS
	 ZfS6Qhh3pNYcP26wFrxPGI1ulN2hQlMRunsdHC4F/T7cWMN+PJop7wYny72r1Aw3hcObu
	 85xD0SF/Im8+poR8teoiUH+b3Kt2t4srOBwHS9PSuRl5YQ02kYvuex1CJcHSCezEXwQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796182174;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=iD8YYrscxCTI9RZc21enb/Kzqf9q7JSGKAI18QDW4L8=;
	b=BNpBzRbK+RVWY/jZSjedYD6xFRLwJZsRtv7+84F3mF+/051GQztI0IHmovNKBuInuEaq
	 4Lry4IlMo7gsgOExPR5lKwIWII45qEdt5Vgb3HupQJYvfOeZRyrvSRLWtXhNBGze/poq3
	 lbgGnS5yo15AoHskQSTCEFvj5XftKIFpJudvJCPhOI05phZ+nH3HtwIAbKES8Pn/XnBNM
	 OcEj7noP0B/3kQdLUm8LPozUCKp6ZVtx1HDqPIVora+UJIznQvwYhgSKE01+wRtRVj7BS
	 jT2hvAc/i8+LySc//nuerZGMN/gX4bQTeZ7ALr+KyUxzcjU1/54kUdlLw0GLATTEtmA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mbyWFRqR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7040606A31A
	for <linux-rdma@vger.kernel.org>; Wed,  2 Dec 2026 03:29:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mbyWFRqR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A40701F00896;
	Wed,  2 Dec 2026 03:29:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796182174;
	bh=iD8YYrscxCTI9RZc21enb/Kzqf9q7JSGKAI18QDW4L8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=mbyWFRqR9Hxm+pIp9fpXtbcL5aKdEaV4xvZGiNk+It3GDFAAFkNlzL751q5HBQjb2
	 y7s+JqpKz5gtqmypyetVv+fKhalga1C2vj91c7WZQUA4sibvPmYD1N9J3C/jU/961D
	 UGgIoHV3lYm5v3sx/pVNkpxdiMktFyPZH5RKGOlbrG7F3SXsxJcMjpOxUaSi7HL4s0
	 bmWfDo68lngutLUJwPuz0Q69dtxjrihUK6YudT4PsT03mWCenD4sag4j+zRbzd1OxM
	 8uizXcEMk+X2NbuxSAdh3KdjnRdhVfX+N7Fj+Lfx6WR0AO83Sj0NAhu6llyEBbCEOP
	 Jrwkoo34hVFFQ==
Message-ID: <sashiko-outbox-244782@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH v2 3/5] RDMA/hns: Size the doorbell bitmaps for
 PAGE_SIZE_MAX
Reply-To: sashiko-reviews@lists.linux.dev
To: "Eric Curtin" <ericcurtin17@gmail.com>
Cc: linux-rdma@vger.kernel.org
In-Reply-To: <20261202032044.1705331-4-ericcurtin17@gmail.com>
References: <20261202032044.1705331-1-ericcurtin17@gmail.com>
 <20261202032044.1705331-4-ericcurtin17@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Wed, 02 Dec 2026 03:29:34 +0000
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] RDMA/hns: build failure due to undeclared PAGE_SIZE_MAX
--

commit 9e38d632a1eb90afcf10550005a979cf315bbdfd
Author: Eric Curtin <eric.curtin@docker.com>

RDMA/hns: Size the doorbell bitmaps for PAGE_SIZE_MAX

This commit converts HNS_ROCE_DB_PER_PAGE into a macro and introduces
HNS_ROCE_DB_PER_PAGE_MAX based on PAGE_SIZE_MAX to size the order0 and
order1 bitmaps in struct hns_roce_db_pgdir.

> diff --git a/drivers/infiniband/hw/hns/hns_roce_device.h b/drivers/infini=
band/hw/hns/hns_roce_device.h
> index 5890ee69247c2..1cd57a0477fa1 100644
> --- a/drivers/infiniband/hw/hns/hns_roce_device.h
> +++ b/drivers/infiniband/hw/hns/hns_roce_device.h
> @@ -166,9 +166,8 @@ enum {
>  #define HNS_ROCE_DB_TYPE_COUNT			2
>  #define HNS_ROCE_DB_UNIT_SIZE			4
> =20
> -enum {
> -	HNS_ROCE_DB_PER_PAGE =3D PAGE_SIZE / 4
> -};
> +#define HNS_ROCE_DB_PER_PAGE		(PAGE_SIZE / 4)
> +#define HNS_ROCE_DB_PER_PAGE_MAX	(PAGE_SIZE_MAX / 4)
> =20
>  enum hns_roce_reset_stage {
>  	HNS_ROCE_STATE_NON_RST,
> @@ -395,8 +394,9 @@ struct hns_roce_buf {
> =20
>  struct hns_roce_db_pgdir {
>  	struct list_head	list;
> -	DECLARE_BITMAP(order0, HNS_ROCE_DB_PER_PAGE);
> -	DECLARE_BITMAP(order1, HNS_ROCE_DB_PER_PAGE / HNS_ROCE_DB_TYPE_COUNT);
> +	DECLARE_BITMAP(order0, HNS_ROCE_DB_PER_PAGE_MAX);
> +	DECLARE_BITMAP(order1,
> +		       HNS_ROCE_DB_PER_PAGE_MAX / HNS_ROCE_DB_TYPE_COUNT);
>  	unsigned long		*bits[HNS_ROCE_DB_TYPE_COUNT];
>  	u32			*page;
>  	dma_addr_t		db_dma;

[Severity: High]
Where is PAGE_SIZE_MAX defined?  No header in the tree defines
PAGE_SIZE_MAX, so expanding HNS_ROCE_DB_PER_PAGE_MAX in struct
hns_roce_db_pgdir fails to compile with an undeclared identifier error
whenever drivers/infiniband/hw/hns/ is built.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261202032044.1705=
331-1-ericcurtin17@gmail.com?part=3D3
