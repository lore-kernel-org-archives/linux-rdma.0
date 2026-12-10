Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=23.251.234.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796894771;
	b=FkA9CKyvl7RMtbGBFjos5OggVUgP+EvwChCTwNwFfUdOaNk/2MoNSUmTsvVY1XHJw7ul
	 lxpJqw///BSUsLHXVDsjxragQghJfJZNT9OQaiF+L6+bQ5J008tOXO3yYlCb2GWtBz0+i
	 ytK/jrMY9Ai9YvCZ/s+GAF7tBayKlF2mdun3IT2ViWPVcVxRwZZ7C6tXscnDGPbQW7x9q
	 hi2KQSmDxEWV/BbTyzyGHeeewVvXAWsEbt9QmH4VauH60w7SR8k3P0V/LlmA6CFXQD1dV
	 yHsL/DGjfS5odDvfTyacDorZraVOD5SbBrqZ9mMR+tjbNWxvpXBnDJbMRo3k9nynOGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796894771;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:From:To:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-ID:Date:
	 Feedback-ID:X-SES-Outgoing;
	bh=9T/VbXy9/x8+jJJDz+sJ2RjP8zIMoqsPbX2Gn3Abm1o=;
	b=NSd3gL2mRzurseF4rQW5GvRik/h5Yrc55QaGHWrRcrgy56mFkYTtG7l1wcMAf9mOMzkn
	 l4u4LdWRjW2nUS8M045smKXqQNUxGiCBAg7Ds6/qg9Sjkwj25SUE4LkP9bZ9UI+QG6PBO
	 PiHd3TP8XsgZHLbyfpl1XDo2lmPF0op/y1xsVFLN0gvUwNmkJPiDB1R9jComjTPXlnHGa
	 LB5+W9TG9XZgtk0bhgQrQx2T2TfnMvMRC/vgdSz2VbxtQoGf1+CBlagf7pn/1eVdCsDDy
	 YgrWYRf+SV2DDKHknL7qHUSthtvKrqgUOmnuePpLWvzyyWEi9ionRKV3tOr1eylwstA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=chinamailservice.com;
	spf=pass smtp.mailfrom=ap-northeast-1.amazonses.com;
	dkim=pass header.d=chinamailservice.com header.i=@chinamailservice.com header.a=rsa-sha256 header.s=dhsz5z7vkfw4ydv63ebsk4cxzpnfwm3n header.b=1FEU9I4H;
	dkim=pass header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=zh4gjftm6etwoq6afzugpky45synznly header.b=NDMP8CBX;
	arc=none smtp.remote-ip=23.251.234.101
Received: from e234-101.smtp-out.ap-northeast-1.amazonses.com (e234-101.smtp-out.ap-northeast-1.amazonses.com [23.251.234.101])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B2A5606A31A
	for <linux-rdma@vger.kernel.org>; Thu, 10 Dec 2026 09:26:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4B2A5606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=chinamailservice.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ap-northeast-1.amazonses.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=chinamailservice.com header.i=@chinamailservice.com header.a=rsa-sha256 header.s=dhsz5z7vkfw4ydv63ebsk4cxzpnfwm3n header.b=1FEU9I4H;
	dkim=pass (1024-bit key, unprotected) header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=zh4gjftm6etwoq6afzugpky45synznly header.b=NDMP8CBX
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=dhsz5z7vkfw4ydv63ebsk4cxzpnfwm3n; d=chinamailservice.com;
	t=1796894770;
	h=From:To:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:Message-ID:Date;
	bh=9T/VbXy9/x8+jJJDz+sJ2RjP8zIMoqsPbX2Gn3Abm1o=;
	b=1FEU9I4Hnr3G6JAcveL3rha9Hgsso1dqyfEOtbqHlNQJv7WwMpULBLkRyy5Chw1e
	4lpTLUZSQRqfozYf4hUSU0N/9GBi4g5BTyofWBvOBaqKyOW4DEUd1LZHcs/v63WcYi0
	bO9wVGoLSJLFs2gmHUTq+a/RavudZcCKIUwGSrREIxnMHm8rYYbZSlwiplm4whOEYoS
	PvJznVThTbh5OhfRJI+pvPJ3Gvh4kaTUlC/zB+fuSJvqgBiGMcF+KewCpu2ID3zHCZ2
	HZ/dgt2ZiaSFbE2X7EhZ6hDv9l4DrNFnRIG2jE1Qmf8XHgD+YitPj/AaDYq3iCnIDlm
	tZU0iY4VYw==
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=zh4gjftm6etwoq6afzugpky45synznly; d=amazonses.com; t=1796894770;
	h=From:To:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:Message-ID:Date:Feedback-ID;
	bh=9T/VbXy9/x8+jJJDz+sJ2RjP8zIMoqsPbX2Gn3Abm1o=;
	b=NDMP8CBXlajswQMfANRb5BB+PNj8tyEcCNt0JqRmNPbGFuPi7TSyYM0++zd0u+3G
	syqy9jJZzaLntE0QAo1YQ0VsWfbyBkrFMIfZloV9Sa6xAvdLiZKxTKCvEYhwjicAggs
	9jslEy+vCoqK7+FruTRLY7V27Rod6YDtFvypCBuY=
From: Customer Care <care@chinamailservice.com>
To: linux-rdma@vger.kernel.org
Subject: =?UTF-8?Q?Scheduled_suspension_of_your_AWS_account=E2=80=8C=E2=80=8C?=
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
Message-ID: <010601a25f46436f-4c6ee41c-13e8-41af-b06f-344f23eedaf1-000000@ap-northeast-1.amazonses.com>
Date: Thu, 10 Dec 2026 09:26:10 +0000
Feedback-ID: ::1.ap-northeast-1.Ft7eluOYmSKQUkTcnI8PM+9Xat6Asi8qc1bS/8WgUkQ=:AmazonSES
X-SES-Outgoing: 2026.12.10-23.251.234.101

Hello,

An unpaid balance on your AWS account has placed it in the suspension queue=
. The suspension takes effect on 15 December 2026.

Sign in to your AWS console to settle the balance and remove the account fr=
om suspension.

Kind regards,
Customer Care

https://us-east-2-suspension-notice-c529.s3.us-east-2.amazonaws.com/account=
/suspension.html
=E2=80=8B=E2=80=8B
