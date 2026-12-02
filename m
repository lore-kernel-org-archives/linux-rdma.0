Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796244816;
	b=4b6610oTfuUvKHUjM+rrbusUl1eQlDt5NqWEVLd+G87LL/87+AAxnREksMfkG5heUI3x
	 INY+vIC9Zpk7tu3UUq4m8xr9l+n+LIu3Ibrttm0XrGgq3YA2WpgTXryoh3qhgU1jXeGlz
	 T2Pl2IIzmwTK9noO5ObG+tGZp0e0Sdgv+hF72fCv2Vr6X8GzFfaBz2Eya4sEGR6Pb2PUN
	 nhonTylth1ht0rimWMpoC/8AT7u1THruf/Fz+fpoAfWEEhAKlb6a7MtfKleJyvHNS/zC3
	 /lBLAQXh/3UH+MYAEwPr0m1O91+tgxstLuGw1sNFQBxLOhpNVU89dbw8EYgbBLICGIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796244816;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=Gkwive9KuphGh5wx78z//k2O2AM75LKCmPqGk/z2G10=;
	b=hiwf2Br02TZhVHfKZAPl7vWYj6em4sP+rBe7pASv/ecRTHJgcJP6CtVk1AAdTqnt+a7A
	 7yqhSS6RZbAKsWDz8bCbUzKzYwTSF9g/+wtiDSJvyDts+xWE/dD67v/jpUHxrL52pwAvA
	 OvB38VjB9MFRkEYLWlAeK7R/O/q3edN292bDJmZ8HmJQwanU4rFdKpkHwutcWjRr5fPz5
	 Fq54HUU1AfvGB8/ptAzOteyxdWZiunMEdDW4bopyYRkEnZfZp/5FFxRN0B3vdlcsK2Xw/
	 0ZeUojEzt1RrnH9fZ9Ijj17tTfUtG+9xXg7OYr61F4IZVNjdmO6vm9l6X8ALXTL3YSw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JQKLw3oq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3E3D606A32C
	for <linux-rdma@vger.kernel.org>; Wed,  2 Dec 2026 20:53:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JQKLw3oq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 22E6B1F00893;
	Wed,  2 Dec 2026 20:53:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796244816;
	bh=Gkwive9KuphGh5wx78z//k2O2AM75LKCmPqGk/z2G10=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=JQKLw3oqdQUbm5VB+JSoVVRQ86Lf208gblew4LqP1Ia3YlCoULN2oeKedC2YyVGSr
	 Hg8WCixRa1tPQ+shrIFsWJ/vAv8iPJyys/FctADcXN3KSqeLWWwDO3pL4ONhYgTDYO
	 hZAOkNf3WLTOgCKhsDwdt5Qdq0bDnDveyhNa9sCRKIvAvCMzpMSufUKWJJUi4DqD15
	 QaAJMSwg4SFmJphsUJxHh1JiciEfURR9PPBQJ9q/fhAdJH9kHT3dgIArg2Xi+qvRJ3
	 uHvsLm3nzglmJUdUPqd+zMQgy+y8EewS2lMg3/3BykAXJuhydlcJ5J935eWMiSXC3z
	 43FXG3L1bp35g==
Message-ID: <sashiko-outbox-246604@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 0/2] smb: smbdirect: don't use the iWarp port mapper
Reply-To: sashiko-reviews@lists.linux.dev
To: "Stefan Metzmacher" <metze@samba.org>
Cc: linux-rdma@vger.kernel.org
In-Reply-To: <cover.1796244426.git.metze@samba.org>
References: <cover.1796244426.git.metze@samba.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Wed, 02 Dec 2026 20:53:35 +0000
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list

Sashiko has reviewed this 2-patch series and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1796244426.gi=
t.metze@samba.org
