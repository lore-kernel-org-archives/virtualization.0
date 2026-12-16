Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797446414;
	b=wPgzpuI+2HKvSpQY6h1PkNWDRM5J4K9wI/yy+5pnx6tH3b3cl6L1ny4JqGMQiTIO02Rx
	 vA5Zvs50uF1Zb4hEZtqzcaAerTchN5gC/5rgdyJT0svJ9gM4YjinqDGfaWKJVq7a+sUum
	 EXUjQWhNCoIl+4xRo6ylOldGPFvFawwrpLaRqtXhnXXirm4TEyq+wnAnbtwvOrvtnHlgE
	 TAztCmcHECQRVsp22e0y2kJ5vClzWEfLaAIrr4yw+4noagfmTD/+XiQL/TMfzQvS4UQRK
	 H0V3N8tOvlnwlvA51PVJd2IYUKN318WZzzL+UpKOa86OLXBeXLfDuizwb6DAO9P9PFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797446414;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=s9jAcIGlkZSFXMUeQLKu8dQz/wmkLX9UfGnu+KQzuuw=;
	b=zu5Rsa/rAvUUHTd8OBP63yFJ4r6VHsiRfCjtiAhyyKPVGx0QRftotG9MYPc5Dd9jb3hT
	 scCk175l+FDbvcOXBvERYx37SoG3VrKiWN6Hr42KLfGlPO9jmu9eUqZ7khNBgbThpS0f9
	 bFe9aREmgivRrl0dxrVJFvLXkxpZwY6v79gGFglyvf9TsGqfLHdKb7e35aK76dBmfCttX
	 v5TSdYRKuRq8ebhkyd7PF/UGGa/dTVQZvK5VJUIs+ofjZ09TDdYJcExg/927cFE5a+UaD
	 AD3scwnOpjUitdib8ArjEbl04xokBieTdYZlzAaWCzTapgbYaVDzWIaooqML+0a5JkA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Wfuj7ukD;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8AED606A320
	for <virtualization@lists.linux.dev>; Wed, 16 Dec 2026 18:40:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C8AED606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Wfuj7ukD
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bd88ecdb6cso20600185e9.0
        for <virtualization@lists.linux.dev>; Wed, 16 Dec 2026 10:40:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797446412; x=1798051212; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=s9jAcIGlkZSFXMUeQLKu8dQz/wmkLX9UfGnu+KQzuuw=;
        b=Wfuj7ukDhr/G5Y73xXu8h5HsBHreWF3giTtisIRer6opzl9jpynm2HCfw/Ne2GrED6
         VD4a8y5L/AGYj/ZY7wOYJyOwl76A8kdoYLp3Axdc0jB5GZIMit99KsUOHyWcOdOKvvkG
         KnjEarSwl23Ay1PLryNfYxIsGwIAaF4m0LC+p/SJ2Gg9+u8RTqRTvjeX3B8G8t6Hi6A3
         w0xiombu43wUDckvvteeP08NYFcxUzlS32009GjtoCySCdxynbz1GoKRKFSYQhZ0UUPa
         VBmQ2VdmesRsqjuEMhHRGPzPCRuYxL+0NbCbq3nxhNRn5v4VYk77Y+hY8TV8T6x1xNlh
         AlVA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797446412; x=1798051212;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=s9jAcIGlkZSFXMUeQLKu8dQz/wmkLX9UfGnu+KQzuuw=;
        b=SrzlmhAGu+Igvu+p40+IzZD0KvE9B6L0OFWmhtermaq6VnQw0G/OWjVsNeX8k8qdNk
         8aBiXmj2D4QxCoVFsNFc/sy1uEuthVPQTnbf2Kkgzcis9egRiUQPCKVrjbQC3PT/oEww
         X85KBwwMeoSZd6BDdxzYK2K9ZEM+Ct2uh0sdeaQIHpqqopab8ZiRIrFr2Rc6oVmI//K6
         Shci7bIlxVw9m7Xoj7Zg8eVIGWC3bhYHMSezNOfCXc+aXzswxVijJFfQ300WFMif0rQ/
         MpHB1dF+4kSZZ+en+phLCE1/9I+cbkbBXvUSgSKzj1HZYXqTrn1WtHnz0jsI95qUo5YE
         l7bA==
X-Forwarded-Encrypted: i=1; AL+hErHsMzW5AdqMwSGmzyIvdntnaw/raIkN/3qQmvnHklOiEyHTqj3AvG+WaAQ/6/beR6LKEAaJaPo2aTOAcuGOyw==@lists.linux.dev
X-Gm-Message-State: AB4q+uGwHbMRtW5dqMryrSU+D5N0E2QRU5eK7z4Rxz9BVOBbcjuYBr33
	9K/K2YBeKIugl//zKXm/T2uQOyTVOmKHpeVDRhuOKruE/H5WOanOsDvS
X-Gm-Gg: AZFdTZfy7f0PFUy+KYcg+h+sXciGp4vyNUPhGdlH5eNNzRWnwT8OWQi6vqBHV7SmtFc
	r574UADI/gCWUPq7OH9fC2W5RAtIO0TwLMeaAn82wP/l0qSpOQznDakF1CsBHyW5KsJylfWCwBg
	oZ/ZBkM5ehH/Dm3Tqezotcztc3n+PjL80vBbSumjW13fONLqN3glBgZI78/QbBQGb1jpAUs4bUz
	5W0OleJlCcRInSgQ6DUEjEc9491nQA29cN47kh/5ONTU3sSYJMSlI+alNaprPdynpsGDc/MwM95
	yBAf29wvhUCUp6OgNezBvIg0msy3PGDtherinH6ltykj0Aw7WZw60J+TCuXZMxVao/fEH8+oLp9
	oQxWFQglbJXuLB6vvm0ON0/862FJL5r4ZFgJrewyMIqAyKAQGsuR5sOPifPTEf04vy0jEaVfr6x
	W++xYpESgP0JJvl6MIbqXJ29IJOvVWhQhfRr6j8u6JFBiApQ1xxDGrAEl1EeY6VEF6BjKs9GrcR
	fR8FbpbRfbt1bpJJpUNV5RUXh0jjuqyPEHRTGgxEFQKNtD0CBML1CEtGOM0zdE6Y9nHwmPna1py
	HxUj1n33XWapW9n4hTm1JItVn8omvXqGtEcOMWMCvOtKrPcQ5RLLTSdlx8oF1SWEJCZkcA==
X-Received: by 2002:a05:600c:8b08:b0:4bd:945e:e134 with SMTP id 5b1f17b1804b1-4bd945ee330mr58216365e9.25.1797446411996;
        Wed, 16 Dec 2026 10:40:11 -0800 (PST)
Received: from fedora ([2a0e:424:1894:0:1f95:4ca9:4558:4644])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c327e5fsm8100461f8f.38.2026.12.16.10.40.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 10:40:11 -0800 (PST)
From: Alessio Maroni <alessiomaroni0@gmail.com>
To: yury.norov@gmail.com,
	akpm@linux-foundation.org,
	david@kernel.org,
	mst@redhat.com,
	jasowangio@gmail.com,
	eperezma@redhat.com
Cc: linux@rasmusvillemoes.dk,
	xuanzhuo@linux.alibaba.com,
	linux-kernel@vger.kernel.org,
	virtualization@lists.linux.dev,
	Alessio Maroni <alessiomaroni0@gmail.com>
Subject: [PATCH v5 0/2] bitmap: add bitmap_empty_from() and bitmap_full_from()
Date: Wed, 16 Dec 2026 19:40:06 +0100
Message-ID: <20261216184008.10246-1-alessiomaroni0@gmail.com>
X-Mailer: git-send-email 2.56.1
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

This series adds bitmap_empty_from() and bitmap_full_from(), helpers to check whether all bits in a specified bitmap region are clear or set, respectively.

The helpers are then used in virtio-mem to replace the existing bit-search logic.

Changes in v5:
- Address review feedback from Yury Norov.
- Handle empty intervals in the small constant-size path.
- Extend bitmap tests to 300 bits and test every non-empty interval.
- Add Suggested-by attribution and a proper commit description.

Testing:
- make W=1 lib/test_bitmap.o
- make W=1 drivers/virtio/virtio_mem.o
- QEMU x86_64: CONFIG_TEST_BITMAP=y; all 481887 bitmap tests passed.
- git diff --check

Alessio Maroni (2):
  bitmap: add bitmap_empty_from() and bitmap_full_from()
  virtio-mem: use bitmap_empty_from() and bitmap_full_from()

 drivers/virtio/virtio_mem.c | 11 +----
 include/linux/bitmap.h      | 47 ++++++++++++++++++
 lib/test_bitmap.c           | 97 +++++++++++++++++++++++++++++++++++++
 3 files changed, 146 insertions(+), 9 deletions(-)

-- 
2.56.1

