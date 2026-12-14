Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797258086;
	b=SCLSCVtgxrBf8c0sfoeEMIIrjkxvOFOmsEMU6epwunX7y29PS8uVBBXg156sYd8bSsPt
	 N55cady7aiiMwaXQ7/eAGI2GU4qh2Y7NJ9q/hXQeggGfviRetLqHOYDG5n5/Qee3XllhT
	 yYSc0V8yxIOFvQUlXjoJtVQfCm9se7t9MgNJ9VpcDJZbnnIUd83uqO2MsFDI5Z+bQkFcx
	 T7YesvI/0PXXJGWrH8q9kSnvwm0DFk4n8NuJVBBUYoBKarstjznMWHt2R0A3GHaF5xD4T
	 KSubHh1c/BFLLhK9xjMn3usayDLRy+V8bZO8KybjC2+hMJADRBXQyCHvbGvT2lqANYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797258086;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=NR73U9sEVT4Mal4TOcC+Ierh7sm8XlYUDDSjzeqHEMQ=;
	b=XuEEn+RNGyd5GJcOIjwPURZq6SFIFB5Ox6KFPstzNOxIa40+jFSR+YMwRIQBqdHiSHhL
	 TzFB2otwpe4jF6OUCUfzF4IzYBXvuUkFUZIi0ESHWUfPMLw9iKgT07VoCVs6Ema8Knbtg
	 M8yYDhvsfUlH8O3KFohgetUesJgwXiUl5MY0qZHL8hxoL9ntOZFcq3DxribnrxeWwhBkV
	 W7/PgEk4r0r8HqsdVu8Ep7BZPUiERJCSvpxKEisj/DH3Iltx2XFXgwk3n707VUu48Q6oM
	 dxW07Rj2MzkOj/B+VvrYIpRE/V5LmxEFNG4+4s1qy0cmnT/hMFto3dSdjNqPQoGwpIw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=d17XMVMt;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4BE1606A329
	for <linux-rdma@vger.kernel.org>; Mon, 14 Dec 2026 14:21:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=d17XMVMt
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9E3AC1F00936;
	Mon, 14 Dec 2026 14:21:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797258086;
	bh=NR73U9sEVT4Mal4TOcC+Ierh7sm8XlYUDDSjzeqHEMQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=d17XMVMtd8gzquKB8RBaSufZLN+KhX6AeshDtDnRViAX92J2ijOvUUijxSeA0k40e
	 IpaY5SJhU6aQUVM4+62I5lll6+SX0E3LDapOBj+1Z6TjHIuHrVHW3ERkN/cBR9lLVs
	 FGxsYJGT2SVd3hfLyFnZyZjz7TS6K1+ogmkzK6U0RQsmF7373jC+Js1FtvD45oUU71
	 4NA0wKp9cZk8coUk+WQ+wJ880ubg9iTr48Kcux1cuU3GJXAB9ORik98xpFkufciAby
	 P12AcWzbHVTIjUZPC+L9dGa+BDgMCv02Vq1twKbfCgoUS+LNPfDUz8Je0LueJII1zo
	 Csjd1KuI7gNAQ==
Message-ID: <sashiko-outbox-268681@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next v15 0/4] net: mana: concurrent HWC requests
Reply-To: sashiko-reviews@lists.linux.dev
To: "Wei Hu" <weh@linux.microsoft.com>
Cc: linux-rdma@vger.kernel.org
In-Reply-To: <hwc-v15.2ab7d14ab27f49cbbc958e47ac938cd0.0@linux.microsoft.com>
References: <hwc-v15.2ab7d14ab27f49cbbc958e47ac938cd0.0@linux.microsoft.com>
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
Date: Mon, 14 Dec 2026 14:21:26 +0000

Sashiko has finished reviewing this 4-patch series:

- Patch 2: no issues found.
- Patch 1 ("net: mana: track when the HWC has been handed to the PF"): 2
  potential issues (1 Medium, 1 Low)
- Patch 3 ("net: mana: support concurrent HWC requests"): 2 potential
  issues (1 High, 1 Medium)
- Patch 4 ("net: mana: add dynamic HWC queue depth with reinit path"): 5
  potential issues (1 High, 2 Medium, 2 Low)

Detailed reviews have been sent as separate replies to patches 1, 3, and
4.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/hwc-v15.2ab7d14ab27=
f49cbbc958e47ac938cd0.0@linux.microsoft.com
