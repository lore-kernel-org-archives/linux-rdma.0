Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798764346;
	b=WhAMEgQfkUACYloYh5BPOYmIcdPNsVYC5MVUslOiUcb9fMpcccB98y1PtgXDEOTqwl62
	 jfk1XzpfWVoeFNXlodYPm37YMqoHgSScVXOyD7551OvPpvI+a0FC1AlY+e0KBV7L9wH1p
	 HeR1wp4Usir9lhUvzNhfeyANdmXkJL/UFFT/VZAykADgr9ToCS8eTYM3N8fRmFEAcOKoc
	 os8/rHyo2XsJSUGCHC6bo4uYFmY4aJ4eTFPwY/vr9maXxvZtIxYf0VrfEbZFhRO/FhAMH
	 XNR+NK4TZdul/Bdn+WQ1hN1K81OOVPpBDRn6gwsA9udermtNCIjNHOaivO4XBxq+x6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798764346;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=RrGoMEkuFgor9evaWJJqwtAh5qPTAx7t7O+UKTeqFIg=;
	b=EbHdL9a53VcfGAY0cGRLHtpT7vD9R2IGRUsBpZi23twQqj74kZxl5v3OLqVFYZRM20JC
	 EhpNz59/TigMYoYQR8dlrTJu2i158CXEUVTZCV8siachnaP85cbUeQqGHsnaZikUGnA/9
	 LquJlpMecHUe27F4MmbKkhfLO+nQNmilTfe23a+3138MJQ5cVxBSPk1ufNR5JSc6cuMiX
	 1eX2gLWnZy0l0Q2rmKjrunXFIzF2q55M4LFmOv1F+Ff86kDlw1mnoBvPwuC9vCdaBQMm1
	 A6fimiPdwCAWY+/NACrpZLbsCQNCgtY7Dd9MAn1DNEr4vXtplA83Cpm5PB49o1YiS5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="ML8a/brD";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B915606A31F
	for <linux-rdma@vger.kernel.org>; Fri,  1 Jan 2027 00:45:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ML8a/brD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 366621F000C4;
	Fri,  1 Jan 2027 00:45:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798764346;
	bh=RrGoMEkuFgor9evaWJJqwtAh5qPTAx7t7O+UKTeqFIg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ML8a/brDrZufujKIdXdmWxBeCpWfvlaEODt4N/7EwIoJUCBzBRuV1WNexcY/Bhm0o
	 hKjExCMOk8piWuQFF3LBxwC+WjCxpG9ss4QkxBM4Qy7AF1ClpWdZestU10sEUxOfsr
	 +Fu4HZG/gpOUPZYu8/TGyAo7tmIWTm9LMr8HkLhfLtjJ9cK+TSTKgYddDGyzSh0YXg
	 /FmN7KUV3CgWkwaRW2jBbJ1dh7oYwMYbAvEXeQtAqH9/Jm4NvmAo+ZV+S8t4NSWugK
	 tMa9AX/zmjgQ06+VbNonWh5aiY9fZhtV18kfe/fDzCcARaahPGVTdCE7kfHTgXjDW3
	 uHsysfvJQd/zw==
Message-ID: <sashiko-outbox-294403@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] IB/rdmavt: bound num_sge of receive WQEs from user
 space
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?T3JrdW4gRW1pbiBTYXLEsQ==?= <sariorkunemin@gmail.com>
Cc: linux-rdma@vger.kernel.org
In-Reply-To: <20270101-rdmavt-rwqe-num-sge-v1-1-8b8a9a42e190@gmail.com>
References: <20270101-rdmavt-rwqe-num-sge-v1-1-8b8a9a42e190@gmail.com>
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
Date: Fri, 01 Jan 2027 00:45:45 +0000

> For a QP or SRQ created from user space, the receive queue is a
> vmalloc_user() ring that rvt_mmap() maps writable, and the provider
> library posts receive WQEs straight into it. init_sge() then walks
> wqe->num_sge entries of such a WQE and fills qp->r_sg_list, which has
> room for max_sge - 1 entries, without checking num_sge. num_sge is a
> u8, so a user can make the receive path write up to 254 struct rvt_sge
> past r_sg_list. The SGEs are also re-read from the ring after
> rvt_lkey_ok() has checked them.
>=20
> rvt_modify_srq() copies the same num_sge entries from the old ring into
> the new one when an SRQ is resized, writing past the slot and up to
> several KB past the end of the new ring.
>=20
> Read num_sge and the SGEs once and reject WQEs with more SGEs than the
> queue was created with. rvt_post_recv() already does this for kernel
> QPs.
>=20
> Fixes: 832369fa6410 ("IB/{hfi1, qib, rdmavt}: Move logic to allocate rece=
ive WQE into rdmavt")
> Fixes: b8f881b913f3 ("IB/rdmavt: Add srq functionality to rdmavt")
> Cc: stable@vger.kernel.org
> Assisted-by: Claude:claude-opus-5-5
> Signed-off-by: Orkun Emin Sar=C4=B1 <sariorkunemin@gmail.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20270101-rdmavt-rwq=
e-num-sge-v1-1-8b8a9a42e190@gmail.com?part=3D1
