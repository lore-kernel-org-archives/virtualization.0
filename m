Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795916484;
	b=RQHzbEEqqxSy9DmdalPiG5l0Cal0kdpzY8v3OBtmQtcyhIpeYg6mq71OZDb1X4GsNeW7
	 s0XmnYSqTyXjjFQpFvxa6d9c6KbkQuQUPEl1ZP0WYUS35JwZYb5BA90YVy4Ei4X3J5LSZ
	 3rDWCA44WEfkD8txEHQNEee3P00f17zuCLmCO4ijKag06YyD49xpXHHYtkGQ1ACB0HILx
	 aJ+b0yZ//KYYARLXyYvaEENwO+HmtW4QiY1iCs9zWChs4VlhoCng2zrQ4WoMByWoR23GH
	 fXWORlTghNZM7tvkOXEnb3SUwEYILJitB1Y6xidOUqZyXzISgco5jjWkmd4SJ43LPWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795916484;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=kSj7pDrXAP+/hvwKTbkrZkuMCUjQH8GFPL5O5FPIsdA=;
	b=is9zDZ/CzRz2S8URU0vCA3ldYoUBaXicK6b5/YOlaNwyy6I5a/LyKX3nztJ0bPN3i9S1
	 HI42+GXA8G59BPb06NX6FBzfOaxzaizlzZG8Z5HD1kaoW1PBBAXaGk2/whqzeUNHutC3t
	 cO13TM9YM2gg1u8L8aR0ZZ4CfmDctP1TKUso4uubgeaLa+LNXqvy9ML/X7Mw8GFAwxRUl
	 /WHptDVPUn+7xK+Ly7Rdhyw3a0Ui8V5mBdSY7yfobO5t/J4Gpv9qTJdowVHAcoQ724Dh/
	 NnJ2t2q6HgmymWOhGtxKchKsNkKzT7Wfz9yXcV38p0xAKH7CGitZKRa7+u/E89tT2+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qEup3+Un;
	arc=none smtp.remote-ip=209.85.160.174
Received: from mail-qt1-f174.google.com (mail-qt1-f174.google.com [209.85.160.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B76D606A680
	for <virtualization@lists.linux.dev>; Sun, 29 Nov 2026 01:41:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4B76D606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qEup3+Un
Received: by mail-qt1-f174.google.com with SMTP id d75a77b69052e-55d03bfd477so104797771cf.1
        for <virtualization@lists.linux.dev>; Sat, 28 Nov 2026 17:41:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795916483; x=1796521283; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=kSj7pDrXAP+/hvwKTbkrZkuMCUjQH8GFPL5O5FPIsdA=;
        b=qEup3+UnsrsreSmYRPKMLx653UbcpPdsN1RieM0AsZLvi6O8wkM09JT6Tjq6/6ey24
         ygdXBv4NXY2q9rMzt0hwyL7UKkmcDlphV45Fb3TewyxANJUSTxcQa3Z/Fs6tHchPLTqy
         YlaLT6bFO4+4ax87jG1OunGXkM/MkInWDqNdCsAhbq+tTKZqNjh7PlGLVtOqGVpFc3TT
         nFUraoBEAc2k6ky5IGdV0HI7UXUAOHtOqyvvPmOno4K+/q82cTe+FXKFJboT0tt7mXSO
         nbiHvA+hqrVA2T+65dQ1YIS1r1f4/3X49mNSLJSy0RkflJm57L8TUeTJDk6jjCwVnEx+
         ESLw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795916483; x=1796521283;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kSj7pDrXAP+/hvwKTbkrZkuMCUjQH8GFPL5O5FPIsdA=;
        b=1GTJN/9fKVNSpxOQAyyh1sI9yrBps3hKnqWbF7XrHid/cD3kp0//w8zgTqHBWf7ZXM
         4LTwa/W9runsj+MYjF3TSrO6c3fMxkCiSq8hatrYUqwWxv/MGY6aHWWrtS5aAN5T4uky
         ifszzKwn8XYc9mNCE4kVujZWj9sBN9+3dTrz2lSL5ZhhHr0tu0OrWL2ZhB/AEMI6NDGQ
         eHCKKNpiZa9wbtd5kZJA1sEN29PqzyGt8u4DbtbwrS9tC29CXjPn7Waqi6y1NpCu/71n
         qvtrRJHXBY5xnZcXjnTPcDP/hnRMKJ6yUJOiPcdU3OzpuBHLN8z5vjrH/Ams1AwAlPk5
         hOXw==
X-Forwarded-Encrypted: i=1; AL+hErFdiYSSBoSRf14Pu+YnYpAo1N4DYaSaOlvNX33dd1Y0Cbz2tbl3TsurpZ8uWp6GXWz7pX9/BHDpLKH1BayUlg==@lists.linux.dev
X-Gm-Message-State: APuU4Z+PjLT98TUaTtOcJHTY09YgJF6c9wpW84+rC5fdHQ1a4h11SE2f
	OqBnyYqQXiZbY7YdyvN5NLXUQowMp5LFc1yggklV0T/+/Y0BcFItS5aN
X-Gm-Gg: AZFdTZfY52MtEHrte53S+ndTTwXAoV2GgbfZVVcDJPKTFo7XML/J7SNYVSsaKsmEsVv
	/mQmLJyoqPoifvkieSHk6T9yNiM4uNjuSoP42mT7NBEyfTiSjrSakb0ew3CSgztCL1XqrX/+oy3
	hXgZHRLyw6ouWhyA/b50y8G7DOlxaa+qQ8yKqe2pn+wdvMNwT4OKHIOtajD3QF930u0kewF186j
	691aeKEl0qWlfTEAaldlbXPfaXJ/SiHOUPP+fYmD5g/HYykHAeenfIswR4zHOVqP9bJqoYY9Wvy
	3gMVZafmRo9kV7l9JbdPvi0iux+knzQZY2UgRXnm+akp75Llcwxg1ecGf/xEW0SsBgSgqwb+9ca
	WbJJlieSkmvzX3uJJeIAhQNFsV+q57bcMUXl62i2XpKUqXjrcsV0/IU5DV5HjVQF4V/cQofU3jA
	MIfq0FTTKlyq8BX2HQu7N4PFp+wP8TNz9JHDldn8+tXRZQOxNXmyE0R+iOBMr6AXdaFoM/a1Pmw
	LUx14MeFMK1LfD5BldPwg0NGoYUjqJOA33qndP0eTfN3zQ/NrMolWOA3GX/zpjeovpJMh0xfu9t
	hGfDYVNnmQmxdFkNb4lQpRPfB3BOYEuYCK+dItCGs15QYBbzdj5wg5YqBCQzosQhBrlDuVXExqH
	LjfaI
X-Received: by 2002:ac8:598e:0:b0:55d:2f53:4e89 with SMTP id d75a77b69052e-55d76aef4c7mr552707481cf.71.1795916483270;
        Sat, 28 Nov 2026 17:41:23 -0800 (PST)
Received: from localhost ([138.197.109.108])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55d78451407sm247792091cf.2.2026.11.28.17.41.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 17:41:22 -0800 (PST)
From: Nikolai Dokutovich <ndokutovich@gmail.com>
To: "Michael S . Tsirkin" <mst@redhat.com>,
	Jason Wang <jasowangio@gmail.com>
Cc: =?UTF-8?q?Eugenio=20P=C3=A9rez?= <eperezma@redhat.com>,
	Xuan Zhuo <xuanzhuo@linux.alibaba.com>,
	virtualization@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Nikolai Dokutovich <ndokutovich@gmail.com>
Subject: [PATCH] vduse: drop the stale v1 member from vduse_iotlb_entry_v2's doc
Date: Sun, 29 Nov 2026 04:41:20 +0300
Message-ID: <20261129014121.57356-1-ndokutovich@gmail.com>
X-Mailer: git-send-email 2.43.0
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

The structure used to embed struct vduse_iotlb_entry as member v1.  The
fields were flattened into vduse_iotlb_entry_v2 later, but the
kernel-doc still lists @v1.

Fixes: ebcff9dacaf2 ("vduse: avoid adding implicit padding")
Signed-off-by: Nikolai Dokutovich <ndokutovich@gmail.com>
---
 include/uapi/linux/vduse.h | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/include/uapi/linux/vduse.h b/include/uapi/linux/vduse.h
index b7f8c04a0a44..2fb458ea7ef9 100644
--- a/include/uapi/linux/vduse.h
+++ b/include/uapi/linux/vduse.h
@@ -298,7 +298,11 @@ struct vduse_iova_info {
 /**
  * struct vduse_iotlb_entry_v2 - entry of IOTLB to describe one IOVA region
  *
- * @v1: the original vduse_iotlb_entry
+ * @offset: the mmap offset on the returned file descriptor
+ * @start: start of the IOVA region
+ * @last: last of the IOVA region
+ * @perm: access permission of the IOVA region
+ * @padding: padding to align @asid
  * @asid: address space ID of the IOVA region
  * @reserved: for future use, needs to be initialized to zero
  *
-- 
2.43.0

