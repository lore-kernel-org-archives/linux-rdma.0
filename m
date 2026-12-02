Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796182270;
	b=fJSL9wzTB/2jEabATMM+S55OiNEtxWM4wjFbaRTkkvmkCMdg+e/xnWmT1xQWR7EdKrcz
	 n4fiAPRYaH4zsr0D3Pjgu2Hy4TDAXAsWcZfNLE5M5qpyHynYtI1EtuNXEWurRdnskjxpW
	 loDE+qFlNMK6+1CZpbi/JqyvPojuPrt4jCoeejavCTalFcGwkT30/ra7nmw/uTl29paL4
	 omuAKA4r420GgDK0RvQXXigf736MOMo60NR7cVKGdii0hoC5a6orKc+q+MN3FBPshwG7l
	 3t5/cQQwcQFzDAcGFG3ME7WMmAOdjg0swXqO/ZyNLuQbl45J2iZN7TUeGTO34wbK2Yg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796182270;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=M7LG7kOfleByGxTwPXBFlFDVteMu50cHdHD67E9lpMg=;
	b=H3gfkufpxitDISs+RTNwsCymghGFc07u832+i2al0DLxgOw3Ciyn0wdWC4PBZm61OvhJ
	 L9DU1c0cdhuzAKUfsGxceOl1UIsqMOdkA3xJCDKb6GWHDQ03dvyCXKxZaCQFqO3F5NLw3
	 oGtZfbVl5SGyABvhITvAUDtxFlHRH7RbJ6nMlmOl1RgbBEsG/NPNe3JU85gj9AdnkIedj
	 noGYAD5n0zFsZqS7HkCADfEGtMjC6+2TOFI1iF9oATSFz/b7LfznWwKjQ0BuPya2qtMAe
	 p0i2cAxNz3DHqfslzt4gB7Ofgy4dD+Jmx7DEua/qQU3MNQgoRmFozv8EFd3VnjaSAcg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="EEAJbEw/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9748C606A31A
	for <linux-rdma@vger.kernel.org>; Wed,  2 Dec 2026 03:31:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EEAJbEw/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 49E5A1F00896;
	Wed,  2 Dec 2026 03:31:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796182270;
	bh=M7LG7kOfleByGxTwPXBFlFDVteMu50cHdHD67E9lpMg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=EEAJbEw/v9TG9YzWgHG8uJUEKusoTOmgAe77vRmno6bJKKMLWSirQFQPy8c4dwb9c
	 xz5QPp7vBv9JC+LLWAmern4ADAMmnCDFxrjHf6j9bCyHh4rpnAzs3iEOA55dMbPLKD
	 MTqzL7SBmjNydJDc+1cDigNq9g8qmQvOra7ITlNozBxLM7Oq/tHDu4GdL+RwgcvihQ
	 p0ZrJwTeB10QsaqeXQjxCET8WKpXLrYfhmc/DkuuLBFgi8iGuKm3aNay2u1YFIncOa
	 wanY4+GMCAUEnQBohLb0wNHzhtODEGn6WuV/Gt31dI+AghL0VlLxoxJGeR4DeZvPIJ
	 ZOOVXrTUPIW0g==
Message-ID: <sashiko-outbox-244786@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH v2 4/5] RDMA/efa: Check EFA_CHUNK_PAYLOAD_SIZE
 against PAGE_SIZE_MIN
Reply-To: sashiko-reviews@lists.linux.dev
To: "Eric Curtin" <ericcurtin17@gmail.com>
Cc: linux-rdma@vger.kernel.org
In-Reply-To: <20261202032044.1705331-5-ericcurtin17@gmail.com>
References: <20261202032044.1705331-1-ericcurtin17@gmail.com>
 <20261202032044.1705331-5-ericcurtin17@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Wed, 02 Dec 2026 03:31:09 +0000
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
- [High] RDMA/efa: undeclared PAGE_SIZE_MIN in pbl_indirect_initialize()
  breaks build
--

commit 91d66f3b0542356c1efcafa903e48e7d4de94576
Author: Eric Curtin <eric.curtin@docker.com>

RDMA/efa: Check EFA_CHUNK_PAYLOAD_SIZE against PAGE_SIZE_MIN

This commit replaces PAGE_SIZE with PAGE_SIZE_MIN in the BUILD_BUG_ON()
check in pbl_indirect_initialize().

> diff --git a/drivers/infiniband/hw/efa/efa_verbs.c b/drivers/infiniband/h=
w/efa/efa_verbs.c
> index d56eb132545b5..1c27484e5b399 100644
> --- a/drivers/infiniband/hw/efa/efa_verbs.c
> +++ b/drivers/infiniband/hw/efa/efa_verbs.c
> @@ -1478,7 +1478,7 @@ static int pbl_indirect_initialize(struct efa_dev *=
dev, struct pbl_context *pbl)
>  	struct scatterlist *sgl;
>  	int sg_dma_cnt, err;
> =20
> -	BUILD_BUG_ON(EFA_CHUNK_PAYLOAD_SIZE > PAGE_SIZE);
> +	BUILD_BUG_ON(EFA_CHUNK_PAYLOAD_SIZE > PAGE_SIZE_MIN);

[Severity: High]
Does this break the build when CONFIG_INFINIBAND_EFA is enabled?
PAGE_SIZE_MIN is not defined anywhere in the kernel headers, so compiling
drivers/infiniband/hw/efa/efa_verbs.c fails with an undeclared identifier
error.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261202032044.1705=
331-1-ericcurtin17@gmail.com?part=3D4
