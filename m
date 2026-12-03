Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796297555;
	b=z7OwXBKXbZgHAz86rybRg7xO0e3P6MSwkBBjYtt/iOFAEcWOgB0lJPKBu+YW1QWjm55F
	 Cvr6G04PA90HiYBmx8/kRNihv9ReviJL5mv8fI4tohgO/AaQIpUgEmYnJAqOwRpwvHbuP
	 9ZGLI6qF+QGI2DLEFKSab268PqoG4NcOqneOAKglRnMHhUSBlNQsaYNDW5iOKpcqbBqXT
	 TQeEDV3pNOYSqaI3PqDXL8LQUITDxevnfpGyC68QWZ1WhfIE+nD/0hnn7Ui/Pn845Ijtm
	 d7t/Thf/Bpi48KWybovTZ5VhzBSOqza0dY6ORUGhjB9OAR02kI74kTAF8Y5oJwVY4aA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796297555;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=k7bN8vR5u+SsBQxcfAa9yNw5NzXk81XSozSO/jOlT1M=;
	b=JDlOQ/KqJ+4RYUpVWhKeSFUToAsXdjBn49oW4EY6wJ4B4QuW3UU7ceebp2mJT8u8Fuig
	 fCVSwO8A1mcFufYd4mSYyT+ScrgL/h2eQTagJk1zgMInjYs0gnPNO1KAOBxaS/hdjtfAW
	 //WkfV83RZdQF9E4pksH4WB9waNTV38Od9flRtZDXXSlYHUes/Km3MdIGz6GQKpJuBx24
	 gOIzlz32SFzlZdse/UgFkrRT8z9TVTnWik4Wf/oBN+rsLR27Cl+si+neB64oc9zooo0ri
	 3FjuQ9vlpnfls066AwXwR7J/C7aVYGcdkqKSFAuSR6YHxX0loyUXmI/ThyYqjyX4e8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fR6bMAle;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8357D606A339
	for <linux-rdma@vger.kernel.org>; Thu,  3 Dec 2026 11:32:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fR6bMAle
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4A6ED1F00893;
	Thu,  3 Dec 2026 11:32:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796297555;
	bh=k7bN8vR5u+SsBQxcfAa9yNw5NzXk81XSozSO/jOlT1M=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=fR6bMAleZa1Fx8GA4QLBrXQskz3ZzbBJPUA7vkzSE3qWHx2zKexImncE4HShjaLq5
	 e2xAYO9htp3d9A185CFRWfKIMdRo5YzRTd6Ks1bjc1Wb9dbCkmnAMQhqZD98JFJCi+
	 xCDpedJZSuGFTgEBeANJTCS1PlQduG8dpxs++CZbp1gdOwXWMB0YiZJLTRa5Qqzw2v
	 IK+whiyFe2qX0fusnkRtACXlm+//p8xlkswZ6vRWTLRAOz9LDVTqsJ4AS32hipxnJ3
	 IXI/6zCk0q/ibNtFTng35CBz4hOK9Kx0nL085HQABw1pQffDWxNaTRAyA2OHFtlq2E
	 jUJ3VAkjs+a2g==
Message-ID: <sashiko-outbox-247674@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [for-next v4 0/4] RDMA/ionic: Accept CQ, SQ, and RQ rings as
 umem attributes
Reply-To: sashiko-reviews@lists.linux.dev
To: "Abhijit Gangurde" <abhijit.gangurde@amd.com>
Cc: linux-rdma@vger.kernel.org
In-Reply-To: <20261203110805.2577721-1-abhijit.gangurde@amd.com>
References: <20261203110805.2577721-1-abhijit.gangurde@amd.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Thu, 03 Dec 2026 11:32:34 +0000
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list

Sashiko has finished reviewing this 4-patch series:

- Patches 1 and 2: no issues found.
- Patch 3 ("RDMA/ionic: Accept CQ ring buffers as ioctl umem att..."): 4
  potential issues (1 High, 3 Low)
- Patch 4 ("RDMA/ionic: Accept QP SQ and RQ rings as ioctl umem..."): 1
  potential issue (1 Medium)

Detailed reviews have been sent as separate replies to patches 3 and 4.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261203110805.2577=
721-1-abhijit.gangurde@amd.com
