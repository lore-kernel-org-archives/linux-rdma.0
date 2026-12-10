Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796918984;
	b=GrBVvYehUpcbMiUkL0giCS7SyMEta/xSq3KHe6kf1hyARW3Cm9jSZxy+BYw3EcCq6ge/
	 T9x0u9IMUKebvplPwe7W3nRjSwtdHV3dHaABUPTa6Vi2GBuldGCiCKUqy8m7CC4bpjtMA
	 3WLIqPmnd87L+uQGlWpnh8O6AkYVTyfjfl4/oYw9IFg1wphQ39V8FydVghArtyZJ2h4h7
	 EHF4jbYGh08J6wtAZqXnbdwzOvcy1RyTgq2cw9053+AoStZrXIrijXLF40xsPU829B3kR
	 Y+EKgJ2ibwi4yOihUI0+UTVA6dLydffsxESHxr6W92crrauLlJE9u0pgijl1sCkg20w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796918984;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=ALbxmK+hUNNhmsC9fVz5lEzTBSSZc3YqrpWN0oaH9Y0=;
	b=zXhRZ7RY27Nq/RwGLdmef+FP3Dunn13ToScXuZdGXFhkYhdoYnOSnaMlCpnNlXBNaOw8
	 kAkpvHyZrJeBaEiyDJfVp7/zyRXY0UcIwpRmhlPGuc04GdhC3rsOnR/oL0E6FmWc4hqBl
	 IxId+ZyU13tppjZXWS8WlInxtq5UH+7IDZCxnn89VJimuTGsv7mFpPzOPR1AdXmFpEMvf
	 wli5nGVcaQFdm9qi1nYlECNuMfzaQLTjg6uwNr2WXIJwk7aAlHImdku15wn52WEjyfoBj
	 RptFpXsrwekceWFpJw4UxNCJ6y7DQLb6YrmxRBzVFpUHAlwDOctwQMtfef4izBvS7pw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ab3FKnh8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA86C606A327
	for <linux-rdma@vger.kernel.org>; Thu, 10 Dec 2026 16:09:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ab3FKnh8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8171E1F0092B;
	Thu, 10 Dec 2026 16:09:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796918984;
	bh=ALbxmK+hUNNhmsC9fVz5lEzTBSSZc3YqrpWN0oaH9Y0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Ab3FKnh8xqr9aTpFXFA8FChR8w3rIrD3fBGuIrJjLZ23CMK2oH5NYNCWuHVKjqcRj
	 fAbPVbz175CT41Fak8LQugMjggdaACDbB+BUEanxf+xrsazrIYAkQYCiDW97SV+lrv
	 7cWsVHYFeywALDJCFMEAPAdnEXa2Fa2dgTzAt8LQBq8MVmK0QJfmKgIIH3Rjd4eXdi
	 Q74P3WZmG5HcF5PSqodwbq1Qkora0rXRs4CWixDSg7uHuP3I3yblM7rzGGl7KR7tjq
	 d4HVN0HTtLXpS6eLbyGCs6OFHQZMcQkiQxczJYtIJ0KNculomMfSoM3/ZR2gtMtelA
	 tkRDCvWXt6klA==
Message-ID: <sashiko-outbox-261556@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next v4 0/6] tc flower: tunnel key partitioning for
 RX queue steering
Reply-To: sashiko-reviews@lists.linux.dev
To: "Alexandre Cassen" <acassen@corp.free.fr>
Cc: linux-rdma@vger.kernel.org
In-Reply-To: <20261209160921.274900-1-acassen@corp.free.fr>
References: <20261209160921.274900-1-acassen@corp.free.fr>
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
Date: Thu, 10 Dec 2026 16:09:44 +0000

Sashiko has finished reviewing this 6-patch series:

- Patches 3 and 5: no issues found.
- Patch 1 ("net/mlx5e: TC, offload RX queue mapping in NIC flows"): 2
  potential issues (2 Medium)
- Patch 2 ("net: flow_dissector: add a GTP-U TEID key"): 2 potential
  issues (2 Medium)
- Patch 4 ("selftests: forwarding: tc_flower: test the GTP-U TEI..."): 2
  potential issues (2 Low)
- Patch 6 ("docs: networking: describe GTP-U TEID partitioning i..."): 1
  potential issue (1 Low)

Detailed reviews have been sent as separate replies to patches 1, 2, 4,
and 6.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209160921.2749=
00-1-acassen@corp.free.fr
