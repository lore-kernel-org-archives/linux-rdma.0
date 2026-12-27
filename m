Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798383511;
	b=nnNwGzSsCopdxm/0CLRr5xYjFhRpAgWRcuoae7ZkL5+jUCoLWFaNC9p+t6bduiFGra+T
	 QAtyMeWm5BLvYwsphg9COBjg/i6wwzfL3Fy90ICVAnVPT4ySu4art6Lld3o0dC9og3Jf8
	 0y/Q4hGCVlQNXLfma/yvRc8jnsexGbldclY8qtmuldisldN4dKRvBAQlMo0mJgdzzD236
	 KFUcSiogQkh8j3ca1bb3KQnN5YBm++jHTai1+9NvZ/V1prmvSboAd1y+AQKvQgOt2X53s
	 iCfotbKBdwDohZ+Oq2HA87WBziCyYYS00B0iLThbWJ6aGmS0R1FGjK6O1DmWmGONcxQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798383511;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=QFYgCiIdIquzP5ZoUg0QedU/cxKucc2haFIQHmkjyZ8=;
	b=NOtLJ/RK0kXRqasBHVaqNwIP90JOKi4qOFsn89mYp3VRYjFRMCBw5T52YsFPOxdm+LoK
	 L0/e/nYqmJAy025CLpNt3D/1kF0Q7aO/RokqqwtoPQX15rROH4Cr6owkD+zvME76/3lm3
	 xLZbcHWIrL+RM3FYYBJR6sli568M74qgOycVzOl7gGJLtFHjTrO5UvAdQl6YwA4H92rKt
	 s0hsltbKkLAKK8baX4iA76eHlcPcAPNi9IFaznjYnBXtmXVWrmPzQDREsHd2V6nz/zlCZ
	 YeBeAcXVRTHdXlm+c89Wby5AnRwGA6xKPVCo0omQENde2eBCz74Vi1wFKFRDH1vFwLg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=moAN0qT1;
	arc=none smtp.remote-ip=209.85.216.49
Received: from mail-pj1-f49.google.com (mail-pj1-f49.google.com [209.85.216.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6456C606A321
	for <linux-rdma@vger.kernel.org>; Sun, 27 Dec 2026 14:58:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6456C606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=moAN0qT1
Received: by mail-pj1-f49.google.com with SMTP id 98e67ed59e1d1-3bb81a06d39so2065093a91.2
        for <linux-rdma@vger.kernel.org>; Sun, 27 Dec 2026 06:58:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798383511; x=1798988311; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=QFYgCiIdIquzP5ZoUg0QedU/cxKucc2haFIQHmkjyZ8=;
        b=moAN0qT1hh1S/Te/2lCozNKG3N/AOSmuNvh4T8xBKFVBnNZqWfzy74q1SY6kLQPIbK
         BZkVVYINtDcQ/j9cycGWVPQM5HQt80DGPyTUvxtQiuj0aaI+FBzb7FstVESlH3iAYoED
         ruSkS0B0YOMK6+aLFZayf9EeUvD2v601/WjUGY7NX8mUXhbIa9B76qLy7B5y8pMgD+9p
         bOwL5ubOv9Fy8c6mnpbIdZhN3lLKR87YjRPYPznCqm/9woMEhtf9bJNyhr9zInK9ixz7
         BHCsjg2Q3A9iM1I3QAvussVuvjTu4jyIzDVZJMpQlBHiijggjehFG6ZnXyxtb7r5pc+g
         ZxTQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798383511; x=1798988311;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QFYgCiIdIquzP5ZoUg0QedU/cxKucc2haFIQHmkjyZ8=;
        b=zfhPKb9I/j41uJZOjfcK8sDQ5lExPSu/+T0IKXfh5/zlQd4AMTx7MtHk+pM/t0ElOf
         BsEIzpOQ9Q7hj4q7r7qoIoQkchmYtKtBCcliG/HlZg8Gltsc2nZu34BM1L43pxtLYzbt
         oGMY+bEGdi1mcvnSNJbz8ldPofiEXpeWtaniSbEg8mfprAmW8rOJllKkcyvfwO46XySN
         G5mphqp3pLcaPH9dWR01la7oGgl+cI9vlVMkphP47r034rscmfDLc5LgcjADKxQUd1x9
         z3oawfnrJnGfYymRM8gs0KnxxxLMWypreuxKSwgfVBq7/PDPltyd8bYsbdyJyfkTtsOB
         nlng==
X-Forwarded-Encrypted: i=1; AL+hErEZgWsLsYuAJcBp1w5UPU+hIjRRf4vJdvGtRTBZAKXTGygidBVxTqEPp60hTpiKuQVLVR6K4Jmshanv@vger.kernel.org
X-Gm-Message-State: AB4q+uHq9/LluySN7BxRVs54TepiKhmWveWqUZTJKbOy9CUZKslrlB0P
	fFI8JTmdu+o/51VFUTABHv8lsWoHvrDp49XlO6mdhmFiVpNghExRff4B
X-Gm-Gg: AZFdTZenYvkyzPI6n64SroBLcfA0JYAPu2D+KD53UN06bmEO8mKmdrJgYt+NwyQIv/i
	duhfH6nsnzMXLv8TLv9AO3s5tymfpZiTqIgKmUi8gtqvVg5OukcHYPkNWIOYDE4ex0/IfNKYH9g
	IFOaab6phKAYlToDg7OxhbA36C1e7m3xv9oU7zVasSMrUfnxtIyf3+RMLRHIzMSeRUvthBUS/Td
	gV2tifrhjBVEoG9xcl15B/Zr9GLrDTnePMyRqWM49BmiGkGDiptfeuTPSM9ojfxFYnCmXPl3Fkb
	l9ENJ6S63Iex8wSmcb6D0gHEU4ytx8z/T4Gev5otnxVhqeB0NAm5gqWhzi74PI/vBW89gd8Wv5b
	9Ftvj7j0U4fvyQxlHTOXd5XvBMRM1M88Aizan43Xp/RdO7ubOgzup3lvmaefr0W4SH7jlkxTkAQ
	PRNf3c78IJsUHU/csnaAbDsAJL4Y4rGR8lDv7QNSlVF++7HcQdNYJ5wjVZ6yeUwER1PfUhgBCZp
	Den86/Rtwi9giEyKBLD3mnYB/A0rZtyY8pdIZ721vm9jzEL/LkTfz+mI+A/lHn7EtWtVq/yNUVX
	FHUtDf9cU9TYnxerPh9/QpNsy379le7rKBVz2Qz+nGmzl83qN3VS16caqdi4D/TnoT/3IfDTzJI
	k86U5RC+/OpDu22vlbY7ESjK+ukMWQ09PdDUZLK1XVWOjCzUOepwNvDbhqT7gvsEg532faa0AqV
	McBSeDYiOkACARACxVeA3r9dafcYXaNSeUULJmt5jAdVXQ+N+Y
X-Received: by 2002:a17:90a:b104:b0:3b1:7329:a127 with SMTP id 98e67ed59e1d1-3bbbb48b5eemr9785475a91.20.1798383510506;
        Sun, 27 Dec 2026 06:58:30 -0800 (PST)
Received: from manbing-B360-AORUS-GAMING-3-WIFI.dynamic.kbronet.com.tw (180-177-201-98.dynamic.kbronet.com.tw. [180.177.201.98])
        by smtp.googlemail.com with ESMTPSA id 98e67ed59e1d1-3bbf8da3b87sm20700924a91.6.2026.12.27.06.58.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 06:58:30 -0800 (PST)
From: Eren Chou <manbing3@gmail.com>
To: netdev@vger.kernel.org
Cc: Jay Vosburgh <jv@jvosburgh.net>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Stanislav Fomichev <sdf.kernel@gmail.com>,
	Kuniyuki Iwashima <kuniyu@google.com>,
	linux-rdma@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	syzkaller-bugs@googlegroups.com,
	Eren Chou <manbing3@gmail.com>
Subject: [PATCH net v4 0/2] net: annotate data-races around dev->flags
Date: Sun, 27 Dec 2026 22:58:09 +0800
Message-ID: <20261227145811.1464203-1-manbing3@gmail.com>
X-Mailer: git-send-email 2.43.0
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

syzbot reported a KCSAN data-race on dev->flags between __dev_open()
and the RoCE GID code. Patch 1 fixes the reported race by annotating the
net/core writers and the bond helpers that read dev->flags. Patch 2
annotates the bonding writers of IFF_MASTER and IFF_SLAVE, the bits that
those helpers test.

Compile-tested only; not verified against the syzbot reproducer.

v4:
 - add patch 2 to convert the bonding writers
 - patch 1: update the commit message to refer to patch 2 (no code change)

v3: https://lore.kernel.org/netdev/20261223001140.1940787-1-manbing3@gmail.com/
v2: https://lore.kernel.org/all/20261216232740.1787637-1-manbing3@gmail.com/
v1: https://lore.kernel.org/all/20261215152734.1478335-1-manbing3@gmail.com/

Eren Chou (2):
  net: annotate data-races around dev->flags
  bonding: annotate data-races around dev->flags

 drivers/net/bonding/bond_main.c | 11 ++++++-----
 include/linux/netdevice.h       |  6 ++++--
 net/core/dev.c                  | 11 ++++++-----
 net/core/dev.h                  |  4 ++--
 4 files changed, 18 insertions(+), 14 deletions(-)


base-commit: 093f2c353462d1bdd8d38f9ca08c4304dbc02a3b
-- 
2.43.0

