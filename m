Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.125.188.250
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796626977;
	b=nSMp8NGeBJh/jX/TOh2WNmILuFvwxZCtGeBu731sFwY8XjQS3WKdxp+vZM1L5NWw9awD
	 BfGClgx73EHdAjjBsqhr4FX32f89LJet3bFXzJmE2eJFpuVHWwNKJlYNQCQYQnbybdkKR
	 6Sv7Nhos+V3tngJ3m0je5j/7QI06Bc40oIFIOsOhCT62qT9UdAyCv+NTqnlX55i9xvVG2
	 RaYVwgG4xlcmuqqCmIEss77DBYbHRJkOKQy3NWKYN9UnLguZ9wg+A922BlmKjigF1IcGq
	 mzrCq7MEAUKy2+ivH9Lp6i46xOyQk4GgpFTHJCZn7t7u0g1lUyrdEBtZK7L3gIYf2LQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796626977;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Content-Type:
	 MIME-Version:Content-Transfer-Encoding:X-Launchpad-Message-Rationale:
	 X-Launchpad-Message-For:X-Launchpad-Notification-Type:
	 X-Launchpad-Archive:X-Launchpad-Build-State:To:From:Subject:
	 Message-Id:Date:Reply-To:Sender:Errors-To:Precedence:X-Generated-By:
	 X-Launchpad-Hash;
	bh=ywxT7Jyq+ab0qiRNHSWKlpsjYYtV6KFAhhseCawi+74=;
	b=n4dQITSiF9eWNrl9gAtb99rcBl8uqrbmVyZC6QR5wSwZXVY1IIsOBP10SEu6/w4msnVA
	 Lt+0a4o1xkX258J8wn5HNtUaA1w7MsdAXqq7giHoTLJCGjbofCRMP8dRnpuBjnrguOC2H
	 Y88edwK+cIpL6fspEjgOKRp1j412xKWhek/LXNDRB4QKpAsB5mvrLd5NBQbifNQVFCoc7
	 2I52qcEm6nEn4/Rx/M4chGIWmEQw6wPyGDagDLZ5LZMh05xi/V/Cp4Kbrtl+PB0EbgMxk
	 U6feru8R4d3RamZ56yUSKnnWY6trwijMyk6ECV0P1DyEtZG4+OXBpkhbndt1o7jRKFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=launchpad.net;
	spf=pass smtp.mailfrom=launchpad.net;
	dkim=pass header.d=launchpad.net header.i=@launchpad.net header.a=rsa-sha256 header.s=20210803 header.b=ptQBObYK;
	arc=none smtp.remote-ip=185.125.188.250
Received: from smtp-relay-services-0.canonical.com (smtp-relay-services-0.canonical.com [185.125.188.250])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E621C606A31D
	for <linux-rdma@vger.kernel.org>; Mon,  7 Dec 2026 07:02:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E621C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=launchpad.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=launchpad.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=launchpad.net header.i=@launchpad.net header.a=rsa-sha256 header.s=20210803 header.b=ptQBObYK
Received: from juju-98d295-prod-launchpad-51.localdomain (unknown [10.131.215.15])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-relay-services-0.canonical.com (Postfix) with ESMTPSA id A1D7041B7F
	for <linux-rdma@vger.kernel.org>; Mon,  7 Dec 2026 07:02:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=launchpad.net;
	s=20210803; t=1796626969;
	bh=ywxT7Jyq+ab0qiRNHSWKlpsjYYtV6KFAhhseCawi+74=;
	h=Content-Type:MIME-Version:To:From:Subject:Message-Id:Date:
	 Reply-To;
	b=ptQBObYKdPX8vmjIL/Shfe00kkDiNRrooWKQnUWQHWesQAKsfRzcgGjjD5tqzPysU
	 64UgRthyJqvTtz5SJLvHptCbKr9J+uDvDKJeneTmF+338rhsZg4WRuva1iB9037iCo
	 Lw1/kpmpVqYvTCBziIKB8vjgggKr4BKdKf+0EkkSvbFVs7ArUaY32QAZH9njV3K1vC
	 XCOk/5A3XqKx+5kAhJsFkdNxZQcsINAcCLXkYUlrvh8OQPCPi5t1huS1Xe0NBRvkHY
	 R69ZJ6B3P6thrbTqtQCq9IOaitbERIZ/IqxNQuKyCIH6lTuRJV5k30xLnDe4zhlPKc
	 m4NoAUSfUyGlw==
Received: from [10.131.215.15] (localhost [127.0.0.1])
	by juju-98d295-prod-launchpad-51.localdomain (Postfix) with ESMTP id 9187FBDB33
	for <linux-rdma@vger.kernel.org>; Mon,  7 Dec 2026 07:02:49 +0000 (UTC)
Content-Type: text/plain; charset="utf-8"
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
X-Launchpad-Message-Rationale: Requester @linux-rdma
X-Launchpad-Message-For: linux-rdma
X-Launchpad-Notification-Type: recipe-build-status
X-Launchpad-Archive: ~linux-rdma/ubuntu/rdma-core-daily
X-Launchpad-Build-State: MANUALDEPWAIT
To: Linux RDMA <linux-rdma@vger.kernel.org>
From: noreply@launchpad.net
Subject: [recipe build #4124873] of ~linux-rdma rdma-core-daily in xenial: Dependency wait
Message-Id: <179662696955.3311606.16487173430193185464.launchpad@juju-98d295-prod-launchpad-51>
Date: Mon, 07 Dec 2026 07:02:49 -0000
Reply-To: noreply@launchpad.net
Sender: noreply@launchpad.net
Errors-To: noreply@launchpad.net
Precedence: bulk
X-Generated-By: Launchpad (canonical.com); Revision="f0ec40ff678377d166ab3b4f3cbe1631738a6d91"; Instance="launchpad-buildd-manager"
X-Launchpad-Hash: 38f06885915603a7b985be80e9393763d175cb4c

 * State: Dependency wait
 * Recipe: linux-rdma/rdma-core-daily
 * Archive: ~linux-rdma/ubuntu/rdma-core-daily
 * Distroseries: xenial
 * Duration: 2 minutes
 * Build Log: https://launchpad.net/~linux-rdma/+archive/ubuntu/rdma-core-d=
aily/+recipebuild/4124873/+files/buildlog.txt.gz
 * Upload Log:=20
 * Builder: https://launchpad.net/builders/lcy02-amd64-057

--=20
https://launchpad.net/~linux-rdma/+archive/ubuntu/rdma-core-daily/+recipebu=
ild/4124873
Your team Linux RDMA is the requester of the build.

