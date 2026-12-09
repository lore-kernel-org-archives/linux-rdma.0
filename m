Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=54.240.8.57
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796810985;
	b=4/4SvziUpk4sUVAEYBHLyehcxuzZQW4LtaW6ntKuqrcZGDxa+5f9qH3ZCRCaeRblKftP
	 dHUPcEEvHZ89V8pm1mKE9Rhx8MQ3l9lctcEvcmCc+f1H/fKs25nN+7tdaA4A+r5PY8AlY
	 bj7+agQHJBj1WWxjgIyaDCzmQFDrAWfGtX2G5LCMonN6cvOwGuUEws25nBnlwn+Nrkf/B
	 +Zzhxe4XQMoCKQ2U7i3R+mpU8Yjluh5iMnJm6dsQdYLpxMUNjvZxi299M35uvghPIdtzn
	 V9kEperIBPAo/NzxyipZbF27ToNTGwMK2/Bn9ZQ0SNahz1jqIkUCzhs08PliyLPMHjw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796810985;
	h=DMARC-Filter:DKIM-Signature:From:To:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-ID:Date:Feedback-ID:
	 X-SES-Outgoing;
	bh=MCpY95wnJiZIy5zKdFTmW3Mie+Eh7pmXuYkaPBT0t4Y=;
	b=v93SHnMyMHKhpIUI5Hu7zYP5KQdl+2EOxmEml00lTkXTbWhFz4UKThkxd0MFlsAx280d
	 +eMi0t/++mrlY94PecGf9S1bnilOMZTFSsuZVeNpGtUq1yGjmz0mIlTRNWEH1pdi7AgpF
	 hZUWCanpurkcwnwjZrWYEJZrwr6NlKxwh7YYnPP5iGyIUHd8qcmDO7j0+5fobdmrQq9xd
	 kZxHR6Nl96QvgiGuX0QxiXohV3fgWTcYpN/r1K74z2t9TvfPZmDUPkq6LmTcnRUfCrju9
	 Oo8a3Z5+Cv37meWkBD/ZrPSa1dkPZAf08jvFBTds9eb7WWNeykvuYgtfk9OSaTF7S0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=mslogicmx.net;
	spf=pass smtp.mailfrom=amazonses.com;
	dkim=pass header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=224i4yxa5dv7c2xz3womw6peuasteono header.b=G0+javHK;
	arc=none smtp.remote-ip=54.240.8.57
Received: from a8-57.smtp-out.amazonses.com (a8-57.smtp-out.amazonses.com [54.240.8.57])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C45E606A330
	for <linux-rdma@vger.kernel.org>; Wed,  9 Dec 2026 10:09:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3C45E606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mslogicmx.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amazonses.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=224i4yxa5dv7c2xz3womw6peuasteono header.b=G0+javHK
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=224i4yxa5dv7c2xz3womw6peuasteono; d=amazonses.com; t=1796810984;
	h=From:To:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:Message-ID:Date:Feedback-ID;
	bh=MCpY95wnJiZIy5zKdFTmW3Mie+Eh7pmXuYkaPBT0t4Y=;
	b=G0+javHKW/6px6N0KSBdHXm7c9VQG3rzNfWTLKxkPhkDeKCAX7DJPH9v6IpXX9Fh
	XT3yW6fRjgW8uDq3qV5MBUZefJI3NwDCc3tzOWS8bkVh08HKWUVVXGFf+7BdB4iyMTn
	XAQliFvzHp0+I+CGx01OBpPbhujmBGyNvGwp/eXk=
From: Customer Billing <support@mslogicmx.net>
To: linux-rdma@vger.kernel.org
Subject: =?UTF-8?Q?About_your_AWS_account_(?=
 =?UTF-8?Q?suspension_12_December)=E2=80=8D=E2=80=8D?=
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
Message-ID: <010001a25a47cb06-ecc1acac-d4f8-4c63-a472-b9a39e0526f5-000000@email.amazonses.com>
Date: Wed, 9 Dec 2026 10:09:44 +0000
Feedback-ID: ::1.us-east-1.n+24UPVcaYZJiGnc8Dt+DsYB4MesNF1Vay6PuGlAPgo=:AmazonSES
X-SES-Outgoing: 2026.12.09-54.240.8.57

Hello,

We need to let you know that your AWS account will be suspended on 12 Decem=
ber 2026 because a recent payment did not go through.

Please sign in to your AWS console to settle the balance:

https://us-east-2-final-notice-0ffd.s3.us-east-2.amazonaws.com/account/fina=
l.html?ref=3Dbilling&utm_medium=3Daccount-notice

Kind regards,
Customer Billing Team=E2=80=8C=E2=80=8C
