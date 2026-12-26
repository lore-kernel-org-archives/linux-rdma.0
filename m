Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798290559;
	b=k6xIuYoNtP6k0O4oMWjLyraSfg7lVf47hZRDCugU9JC0lGqL4BFSQIQW5emu2L91sZlX
	 1/wKK7GAK/k0rEr7DBE5nx1aRq+6qKhuJT3memhKNmkUg/yms9zD1NP4ixxmjPnaYVvTm
	 CmsieNGg7jxst+JS6+gVV7pkC2cgLEKEh95E2JOzzvm7xWTDdSrzWLws81fi+/47XsMXV
	 PFFJVJ4HRJxMVa2E/BigvxqOpfeSQW4sL/ZEaNSxiNYUeDxwlNCfPPWJ5SRGjYIIC50gw
	 DO3m475y8Q/PIjAS71c/alwDERlK/6UWjiTrMrpLELhZwTlah5FyxbSxjz6kKT54NMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798290559;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=sDIAIL/0eWUDZkrKTYDBDzjCZ5buDW05/vZ+NkhNIE0=;
	b=yirJUYySsd0TfBZCZiHSTC9lu3tX9eCsQid/kJbfRofdg7iO7p5856SxXNfwI84VzwZ9
	 WOpdBg2mBKaV6B/ui/P0hQvHZQ3KNviwDKYQfBD371RB51Qy9o8LVuS5KFFK8uykH+8G2
	 f/3zvkEeEs95AcG0t6Oicqf8ASQdkpGAXpOKhmLtNLVqj7ud0QBQFESl/sHDeav6zWqdF
	 t6oeL3jS/gMFtcX5dW1OoRjhSkbWyV0av0LCchTnaQiM8R4aoPqJvThpOaBmaIg7ZuTwz
	 Mvsop6ZoVWI5cnglU8VDG0v88NBIyRw89hPbuIKs1AMSG+85ND1sVxlYAkxRkPbp8Eg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=U1Nt7Byr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F43C606A321
	for <linux-rdma@vger.kernel.org>; Sat, 26 Dec 2026 13:09:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=U1Nt7Byr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2633C1F000DA;
	Sat, 26 Dec 2026 13:09:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798290559;
	bh=sDIAIL/0eWUDZkrKTYDBDzjCZ5buDW05/vZ+NkhNIE0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=U1Nt7ByrZiN7h8yzDSG+ndrGJEdVpYQghpk67GiAjd4r9IVJkaFJ3tX7G1b17oSTh
	 f5hT07hy6eKMJq6f0H01XCeqcEjf29UaUXUEHhwC8NWH1DOKgT8/nO2x1q8YP1drVS
	 EynSiqmIIMLm0H4dGZ1zoetMDBjfSGvPO/i/2g9thTZZsfH4tgMRNrMkdDom/zN92c
	 YZ7O4Clgq3a7bfT6i8+jqMNh6EtCLLJsiGLKNdbbdfWKN4DTjRfEydPRzQ01qBWgLR
	 4uN4gWI7dzTqOSH7kCYqix8jPEgrfBT2+pWoN2B0YlU3a+wL9awOwbCO+oTfo5ZsSz
	 hXYq/lOvGOYJQ==
Message-ID: <sashiko-outbox-288954@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 0/2] RDMA/rxe: Fix send-queue completion error
 statuses
Reply-To: sashiko-reviews@lists.linux.dev
To: "Vangelis Tasoulas" <vangelis@tasoulas.net>
Cc: linux-rdma@vger.kernel.org
In-Reply-To: <20261226-b4-rxe-send-queue-errors-v3-0-9ea40b0f9b97@tasoulas.net>
References: <20261226-b4-rxe-send-queue-errors-v3-0-9ea40b0f9b97@tasoulas.net>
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
Date: Sat, 26 Dec 2026 13:09:18 +0000

Sashiko has finished reviewing this 2-patch series:

- Patch 2: no issues found.
- Patch 1 ("RDMA/rxe: Respect WC statuses when flushing SEND WQEs"): 1
  potential issue (1 Medium)

A detailed review has been sent as a separate reply to patch 1.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261226-b4-rxe-sen=
d-queue-errors-v3-0-9ea40b0f9b97@tasoulas.net
