Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798357055;
	b=T0iBcczHNzD3+J7M6galVLBZuSFrfyUhZLX1cGfrD8dCgP/05HZsnP8uzpkGs2ZJzhlG
	 fRX35aInDAu8M8d5VgGQ/QyeKYsnU7SJ0b+XRcTnrVnqMvnX0olXMHjV3O4tnTLXPj+RM
	 bLd094nk+yITr5BvDCITspJXLYq2PtfJvZd+5V3z4E54AW5UmI5Jmi8FiXV6mppYsJYqu
	 eOmAWk8gW+YpbY6RixvHrSaHJkBBF/WylU5LmHJqF/P2CvsI5VmHulN5fY4IKjNWS4CUd
	 z709YVrf6XBeW/0E4YGLKx8tEHGSc744bjcu1Z48GJ8q+3Oy8RA2mHKIP32k/+bFnjw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798357055;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=1vAfb9ofkWWddpy4i0jc+nUz5gdqzGaQhD61d11gLtQ=;
	b=oktxCD/EZOHWak/ii/lFu0gpDfBE05F8y3zlzTSDKEnnNDM2rnWvB6CIJBAxCY0plI/E
	 uyEabykoeq6mQBR/mPtkoCHVeQmxhcv0hyW0Wo4No3Gt8E6W3r1Oo7SztTkdLx72yRW9a
	 vN/T4W8eJk76pW3SwLiIO2hsRynUGantFkJ1h9JiK4p1GRqOjUgNol39DUuJsInIURzSr
	 vdAJXUCatcKiASzRh7mRPB7RCwToFoS2BhnGzhdDxSEix4zIKPZdH7huCdW/MjovI0tem
	 JbFcYA1MhBTclOMB3MyTPGskRAX5XH7xuIKOjwXDt/630Q6WZoI+hFiY3Vzr2j5sPuQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ye5ffrhk;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F882606A31A
	for <linux-rdma@vger.kernel.org>; Sun, 27 Dec 2026 07:37:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ye5ffrhk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8809E1F000D9;
	Sun, 27 Dec 2026 07:37:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798357054;
	bh=1vAfb9ofkWWddpy4i0jc+nUz5gdqzGaQhD61d11gLtQ=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=Ye5ffrhkqxitE2Jo/pq8HCzOoAJs9IDWTe5+VaQl2qPGzFFUljtVh8k2Bt7YN5nFW
	 xfeRwI6hQ8uUXTVEsaq+PYVT0fGRBtjfz1VG/nOtciNc+0sDHxjmZFb5PesEEnpAlG
	 IhsZCfhzQJu6iynLO1I6QuLbklmTZeTnQyJI0IEMBtFE5HPUMrILmySeR4mpOW9Cuq
	 eXQ2kGcdwg/EvUg9TP1qFzTdq1deEpOd9T2D9JpPLjGdpHnMQhRY2PnrH9HFfOuVVa
	 Y8SO16XLy+yDKNchEAtqQpe53uE9zBs18r5wSgp9I3zIcPueriHlzZgVk8egUciu04
	 d0WPg8rX5NTGQ==
Message-ID: <sashiko-outbox-289463@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] RDMA/cma: Include netns in the neighbour update lookup
 key
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jaeyeong Lee" <lee@jaeyeong.cc>, linux-rdma@vger.kernel.org
In-Reply-To: <20261227.bug106.4c8b28e70acffb41@jaeyeong.cc>
References: <20261227.bug106.4c8b28e70acffb41@jaeyeong.cc>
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
Date: Sun, 27 Dec 2026 07:37:34 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] RDMA/cma: missing Signed-off-by trailer in commit message
--

commit fc8529ef934136f1e183965458a621a1edc4754e
Author: Jaeyeong Lee <lee@jaeyeong.cc>

> RDMA/cma: Include netns in the neighbour update lookup key
>
> The global id_table groups CM IDs by bound interface index and
> destination IP address. cma_netevent_callback() uses the same key to find
> connections affected by a neighbour update. Interface indices and IP
> addresses can be identical in different network namespaces.
>
> A neighbour update in one namespace can therefore select CM IDs from
> another namespace. If the hardware address differs, the callback queues
> RDMA_CM_EVENT_UNREACHABLE with -ETIMEDOUT for those unrelated IDs.
>
> Include the namespace cookie in the tree comparison before the
> interface index and address. Use the CM ID's referenced namespace when
> inserting and removing entries, and the neighbour device's namespace
> when handling either IPv4 or IPv6 updates. This keeps IDs from distinct
> namespaces in separate tree entries even when the other key fields
> match.
>
> This issue was found with static analysis.
>
> Fixes: fc008bdbf1cd ("RDMA/core: Add an rb_tree that stores cm_ids sorted=
 by ifindex and remote IP")

[Severity: High]
This patch is missing a Signed-off-by trailer, which is required to
certify the Developer's Certificate of Origin before it can be merged.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261227.bug106.4c8=
b28e70acffb41@jaeyeong.cc?part=3D1
