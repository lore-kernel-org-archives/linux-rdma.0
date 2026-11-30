Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796007467;
	b=zwt3DUVCkzfUE2wtB07lmWcNiB4W8IzQa2WHC2ynP2JR4r61AVZBihbHSn25opiTm6it
	 QzV87hjw1fwgMpQz3XxQKtgbKCEfEH+ek0w7XFG3THS7LlbUWv5mT5ihJyzVJVFaAzEd0
	 u8AV8rQst7DkzyRngvZToWyhXAYUq74lyW0ke5LieHTR9d1hkWMpRAgTNQkTuOEPmkkaM
	 F2/RRjRaEY2ljtt00CSAiTGFLbzxjX4g5ShqsfV+gW5DdKJ4Nj0otfWbbMUPXM0K2l5lA
	 ZoQj9B6bjQiodJupo7A+FnxF0zKT132OrYp+UMN3/odB3oZpUvHxd5ImTyxCraC1oAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796007467;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=QHXYk/qkPVkhro7qi4spnm9G81n4Mu3Gb1X5ztqdfeE=;
	b=VUyEVsMqNAWLqKInFTzzrlOSMiXxSfgdLvKFr/dmK3qAr+TVFvKVR2ac3vJBk4aYNs1Z
	 GSTQ/M+c3po6WCT7y6yjmKHPYHWCVe065OYsxrWvgoKBwBJFyIKPrxxpWoFaz3HNB78pT
	 mapLVHZHottNp9sBVpFHM1+mE5r07fF+PxxtXZ11D9UiEEr/byV6Lqd7woPWU4o5UpqV4
	 jBLWhZWGk2HvSCEpsp6gmvFr97qfNdqvfwJ62DmPKdmaFVeyzKkq17NsRFbU5GbEo7ZHj
	 OyG3kfI1bNTQ5Z75CQmKBw3MkKE8pmlBQyp5PcRRJXjlUjUton6Ofih01A/iiWSnEnA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iminvVZv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7ECAF606A32D
	for <linux-rdma@vger.kernel.org>; Mon, 30 Nov 2026 02:57:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iminvVZv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 44BD51F00897;
	Mon, 30 Nov 2026 02:57:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796007467;
	bh=QHXYk/qkPVkhro7qi4spnm9G81n4Mu3Gb1X5ztqdfeE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=iminvVZvetycDTfiNX+HrPAW1PS7+Gd6OFXBiW3W72CoIX2syxxoG/+jSGN2tMRfr
	 KQpvxsMqDegq6K5/2iNlqFSugOf56rFYav81cwYrlGO/RIB3n3npvWAUH8L8oVxOXs
	 1nfcDFWR/OhPow6u4d1Xr1rg8pVERnhLOiRUup1jmbcGcyB0RYquq89i/iQkyzT8kR
	 ckqxA55+m7WG7z3Ykl2wtMz0cCmEK2p/1W1Q45Ybx0lJq07H9MPHaCKyA3C4vKmVx9
	 mr6tYH2O9lRXTxp9wJ+1pkDSdHH9FITDNZhnQFplmbaCEc+4L+Txq+WRJJMmBoKb59
	 QvwtThwdZfK4g==
Message-ID: <sashiko-outbox-240276@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net v2] net/mlx4: fix error propagation in
 mlx4_load_one()
Reply-To: sashiko-reviews@lists.linux.dev
To: mdshahid03@gmail.com
Cc: linux-rdma@vger.kernel.org
In-Reply-To: <20261130024959.13483-1-mdshahid03@gmail.com>
References: <20261130024959.13483-1-mdshahid03@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 30 Nov 2026 02:57:46 +0000
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list

> From: Mohammad Shahid <mdshahid03@gmail.com>
>=20
> The return value of mlx4_check_dev_cap() is not assigned to err at
> two places in mlx4_load_one().
>=20
> If the helper returns an error, execution jumps to err_fw, but err
> may still contain zero from the previous successful operation.
>=20
> Assigning the helper's return value to err ensures that the error is
> correctly propagated.
>=20
> Also, return -EINVAL from mlx4_check_dev_cap() instead of using a
> private error value for an invalid VF configuration.
>=20
> Fixes: de966c592802 ("net/mlx4_core: Support more than 64 VFs")
> Signed-off-by: Mohammad Shahid <mdshahid03@gmail.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261130024959.1348=
3-1-mdshahid03@gmail.com?part=3D1
