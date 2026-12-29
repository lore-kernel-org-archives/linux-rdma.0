Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798574816;
	b=wLz4+BzRB/ea7FcRTdr1MIcIMh+I+06235N+XtzoWQSU1zpQU+zmii+uJIYkOK00XEoL
	 c8tifgUg/Tdov0cAM9N32omNrHAGYohP0qykfKplE5l0JEEoLs0qIiGBduV0WA3DlHLez
	 jmLJTRTZdj+4tmEodv9Fd5+PiEqtDwqf8jmr17gH/th5PjArD0h4xZMXXs7Joc2pLmfSw
	 X6tA+sm4AiNDqzi7YbGyrsi0m4G7g8A8uQcyFOfDLRCL3kgIp35V3AH8cRyPk1HoXXnCd
	 mfatSzkttsrA/FFjkPjd9j0ohM665ntX2MHvMrr32MQZi/kaoxib+LvDXxsKww1a4cQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798574816;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=mVu0FXGze/yCSNl80nrG7GTIqTbA7ojDAd+zE+mRISc=;
	b=PCvptdQ+9r9SlmR2bG7ldXvke08jmgQLltZO46xBNJCgcLebPU3VQmrRZSMdfdOr2vge
	 BQnXeLETmhrm37hkJITnuhtTd8jtsfVr8RLIZQjEFToBrr6XtJE0QUHgTm9EbGoUKSIjb
	 rF5+u5Mii2HTIxiMvPcaHo78WCtCbwjJW5U0U7MBZZEEmM/Zimmgh4FaNVAHoY1MchTYs
	 upj0qETg8+Qc3eWWWGZSD4U7FVVpCYlTxSn4PQppHDeuAH+t4+Zmdffm2yjb/KDoB3SWV
	 CDyMuV5pPNh2Dnt9hnvGcsv+Cyxk7TuGiVTB+VVVoG9bs4rWVCcC0voSZeOQGhmUBuQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WvqoTNtd;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8622B606A690
	for <linux-rdma@vger.kernel.org>; Tue, 29 Dec 2026 20:06:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WvqoTNtd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DB1281F000E7;
	Tue, 29 Dec 2026 20:06:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798574816;
	bh=mVu0FXGze/yCSNl80nrG7GTIqTbA7ojDAd+zE+mRISc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=WvqoTNtd1JKntrAwIWY6idzcdvBcVsdYTF/10OR5e+7DBRGxIZ4+GkkS43VglNKFu
	 tpiqfK5KJaODUtS/FA3flBSjvWmmuBqQUqJODADgJUUNLJzjJmJubI8/uLIMn/rr7C
	 Lt+Ftm1ZkkY6f1FsDJBVmf9UxH7O/xGWx4laiYLF/3X46XUxTZYNJCbG3eZZBiNAu3
	 C8xqCwbvdBvuOPnSpcXp2RioTqxfM43AZDNCKe7zoQfRkZg9ZADDHoRU4VvELN5VAS
	 rtd4V8mWXViuo9z+kkSQbTqASSwbMmZA7Z8UwC+WJNlNsoLU3UUJJGI3FtS7j33cNk
	 ODlTpMTWpalfA==
Message-ID: <sashiko-outbox-292044@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH rdma-next v2] RDMA/irdma: Make reset and vchnl_up flags
 plain bools
Reply-To: sashiko-reviews@lists.linux.dev
To: "Priyank Rathod" <rathodpriyank@google.com>
Cc: linux-rdma@vger.kernel.org
In-Reply-To: <20261229195555.248686-2-rathodpriyank@google.com>
References: <20261229195555.248686-2-rathodpriyank@google.com>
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
Date: Tue, 29 Dec 2026 20:06:55 +0000

> rf->reset and sc_dev.vchnl_up are 1-bit bitfields written without a
> lock from several contexts: CQP timeout handling, the IIDC event
> handlers and the virtual channel timeout. A bitfield store is a
> read-modify-write of the whole storage unit, so it can race with stores
> to neighbouring flags:
>=20
> - rf->reset shares its byte with rf->hwqp1_rsvd, which QP create and
>   destroy update at runtime. A lost store can leave a reset unnoticed,
>   so CQP commands keep being posted, or corrupt the QP1 reservation.
> - sc_dev.vchnl_up shares its byte with sc_dev.ceq_valid, which CEQ 0
>   setup and teardown update.
>=20
> Make both flags standalone bools so their stores no longer touch other
> flags.
>=20
> Fixes: d6ed4b69b8ea ("RDMA/irdma: Add GEN3 virtual QP1 support")
> Fixes: d5edd33364a5 ("RDMA/irdma: Add GEN3 core driver support")
> Signed-off-by: Priyank Rathod <rathodpriyank@google.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261229195555.2486=
86-2-rathodpriyank@google.com?part=3D1
