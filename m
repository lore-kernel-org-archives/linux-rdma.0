Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797416584;
	b=NIoqlS336bBpq6Zult+CnmJsTKAZynX5IH53prJblVe3uanbeNU3sNEFp0odpqJniSmv
	 3SA526ewHin967SxaKE+0r0oZPl8iL/X3qHjGnFsqUYz800k3s0pjYFVUDQ6AQ24ZeUEo
	 kEkubr0/bbpmWPum9tuuUNhryfyOKRiEAZvo3gIIquZGVXHtpSFJ5BXvMI5FkUUv5uKAb
	 2QLrEDRaaY0jRHz7ZelqX5DmaeRQ+Za8Lcg6IE1Gk6PFewGsuwpvo3flp9eEqMUN3XERJ
	 x+SZjy06CFYvfcq2rheW+akluvMImmEjTPCRTZ9M96HzkzyL8qYyXGkJjsa4zPNmtYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797416584;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=mVZ+bFPOfNOgMxaz3vWCySX6c/qcU0InnNCbORimCCU=;
	b=dtuNIzWpkOSrLUtK62z474KAmCmjEVjlOGoNJZjKqKCbBAy/VxkZqsYmSg0aXIOxLVR9
	 Pb/dG0U3/gCVpSwUN+fWH0H5a/DCzL3fsTIHWV/+3wih6Qgi8BjV47+TZzx92foLbSaN9
	 mwI5ogwGBO6Rxy6LSNKQ1gFkwOlwG7LDWhyI/m6ETTbmID26CxkvKVByfuK63QX4VVYvs
	 PYXaRZFtSdKZZfrBsEIjYODzHofZv19TUCvYPoJOu1UISwXJExmsKal+LumRpKF5lGRag
	 /Ghwt/u0+Ss4DbdzvBe2l8UzQQsCIwU7BIf157WdqKA8nyI234Zv2cmWdheJWzd6TfQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gJeyt6Vd;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5EB5F606A327
	for <linux-rdma@vger.kernel.org>; Wed, 16 Dec 2026 10:23:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gJeyt6Vd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 102E51F01565;
	Wed, 16 Dec 2026 10:23:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797416584;
	bh=mVZ+bFPOfNOgMxaz3vWCySX6c/qcU0InnNCbORimCCU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=gJeyt6Vd8nUulX0wVYrnRkNDELWMuzMcOGiAGVeIbMTiBtDfWHtMB61TnZlqpHWAp
	 r0Kn0M3vbnhJa5gqPFmjJFRE4Q6NLiWrM56R2rOFxeF8TdFaFSIhDktSbUuvMf40+p
	 e8v4VbwiTwIKcrBYfjmM8RSH6HNIJ6upNyaaVBXxUN+USnmaizbW6BNxEpQmE2vm4Q
	 1fn3b0YLMfJInLodZwhTlJMZ2m3fgsdGhGGaPskVfxjCTtniVu0Ld8H1HyV6V/aPVD
	 ffoTTHhpQPn83bi9So2Wn58Ha/65HeIoBY4HTCMhulrJzsO3KQNTo9BQAMOxSvSzta
	 lWW0/q02rV0iA==
Message-ID: <sashiko-outbox-272742@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next v16 0/4] net: mana: concurrent HWC requests
Reply-To: sashiko-reviews@lists.linux.dev
To: "Wei Hu" <weh@linux.microsoft.com>
Cc: linux-rdma@vger.kernel.org
In-Reply-To: <hwc-v16.5fbcc46c021fbab95eb9a0844e9c7f63.0@linux.microsoft.com>
References: <hwc-v16.5fbcc46c021fbab95eb9a0844e9c7f63.0@linux.microsoft.com>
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
Date: Wed, 16 Dec 2026 10:23:03 +0000

Sashiko has finished reviewing this 4-patch series:

- Patch 3: no issues found.
- Patch 1 ("net: mana: track when the HWC has been handed to the PF"): 1
  potential issue (1 Low)
- Patch 2 ("net: mana: give each HWC message slot its own comple..."): 1
  potential issue (1 Medium)
- Patch 4 ("net: mana: add dynamic HWC queue depth with reinit path"): 3
  potential issues (3 Medium)

Detailed reviews have been sent as separate replies to patches 1, 2, and
4.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/hwc-v16.5fbcc46c021=
fbab95eb9a0844e9c7f63.0@linux.microsoft.com
