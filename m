Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796743038;
	b=hpBx1CWkZgXKvbVkJ5IXFRGBqELF/in1ZhbuvJnV/H9T3/IMQ6ntkOY0nL4BJzytfEDQ
	 rVcbTUhXUNpZc3y/d4Iz72yxCeAMEeugT9mj6PNzyYW6ZQHS1oAEhEA16/p3gbNdqr9nO
	 weKEu4YAw5pdJ2EVy2HRkzyBwpmIeedqvvztp2BrS+cd+Qxhz4GMFTPDils+r04oaNvLo
	 hUVkQfyouiB4suBrR0Due+KUmhGjDukPU+EdkAW4auMmskklDTbjrJCmEanKE7Ox5aiqs
	 i8ohMClnh5jDL+QWkUt1+JMLqD13ksoHHC8EB0jZNYp9deG+tj5kZZcZNvsMM7TWP9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796743038;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=hp19VhPejIgGyG0KWbU+LhL7FiAovx9nqktzltoLtcY=;
	b=5jvgoY2iRT/9c/Ixi1wTa/zjECWUMeRCcsRyPk82gBPrQH9wHYy73qFWsRLRxQjglNws
	 +a/uaAgQb4Gq3OrBOYaDnk4yksv/QW+pgMrbbu2QA2+btixhZHup8mxkMB75JtNtsVMfS
	 P6+SGgPfinu0dzGBVmtuF/l0ziL6ggaLPIEj8pbzx/3qyfFlBDX+CluAV8VNV1Rix/r1t
	 ZhhmzJfB5DmzGBMRpMEAXFSPpWan4r9Ag7jb/vfN60vWww9mgabYRIRGHEsOnk3VEm/l4
	 o8ARbuyALH8PjrqyzDdh31FTsjJx7NhVrkkLfFr8X0+1hf7iAJOlGHytklFwlWaCTpw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Qp+2LRM6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3ACAC606A330
	for <linux-rdma@vger.kernel.org>; Tue,  8 Dec 2026 15:17:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Qp+2LRM6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CA79A1F0092B;
	Tue,  8 Dec 2026 15:17:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796743037;
	bh=hp19VhPejIgGyG0KWbU+LhL7FiAovx9nqktzltoLtcY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Qp+2LRM6M2K5vnKvIk+JkZshN4KMXHxeECzJPInQSFNb2YwgemnoFm+E/usZNIe2o
	 j7ac8KndfzJI+v53gJAWlOYYHEypoa9Co7NqmcR/m/BA+UsBcYyM9MW7LwhFgtq3kl
	 cznlNej1t8PSCTGGE1JGR5FapO/ShJ4AANKXEPzYFIBmmWbxPRwMFVk2SVh2HKqS4f
	 3+WJdkWPGAUfE5U6c/acxgqTFK/VJ3LDnidKR6Pzw6lZMuP6dZ4yYq03ynS2ZdUwLT
	 3Hcg5WL7NyDOaRNsMDBSE6NSbSXG2C1MMinXwij2UQ3kibEb91Nvh/tDeWLHlaTPmC
	 0v3Uf7LULMpKA==
Message-ID: <sashiko-outbox-256871@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next v14 0/5] net: mana: concurrent HWC requests
Reply-To: sashiko-reviews@lists.linux.dev
To: "Wei Hu" <weh@linux.microsoft.com>
Cc: linux-rdma@vger.kernel.org
In-Reply-To: <hwc-v14.a50d19af5d5945c699eae0cbc4b94128.0@linux.microsoft.com>
References: <hwc-v14.a50d19af5d5945c699eae0cbc4b94128.0@linux.microsoft.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Tue, 08 Dec 2026 15:17:17 +0000

Sashiko has finished reviewing this 5-patch series:

- Patch 3: no issues found.
- Patch 1 ("net: mana: validate the HWC doorbell before ringing it"): 1
  potential issue (1 Low)
- Patch 2 ("net: mana: keep HWC queues until the PF acknowledges..."): 2
  potential issues (2 Medium)
- Patch 4 ("net: mana: support concurrent HWC requests"): 7 potential
  issues (3 High, 3 Medium, 1 Low)
- Patch 5 ("net: mana: use the reported HWC queue depth"): 2 potential
  issues (1 Medium, 1 Low)

Detailed reviews have been sent as separate replies to patches 1, 2, 4,
and 5.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/hwc-v14.a50d19af5d5=
945c699eae0cbc4b94128.0@linux.microsoft.com
