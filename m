Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796575016;
	b=QC7vjW4S0ixBxLEsT2H9Q6T8q3BREVj1Npwj3PCoeElWPJubsGr+F4uFF4RQ2gAf752f
	 5JiDUadcAlHRp+JuYRQRi+m3OKOjaDWlNQ34e+604PIJamMQfsS+6L6sySccJsymNsQLk
	 Qmkdh9V8GSlEhZTgIU8vn17v7gYpmVjHnKiodtONEX0i01FBaP/OZPdiEtzxqKZHEfMrQ
	 YfvuQix4nddWzXT3+NrPyzxlzF2yCmmKOn9Fx+HnXCI1fj3s0kUm2qxCREsHMhVZQb1+Y
	 nkYAOfJSnUt87+K6U189gDdTbPWOyH3ieILE95GeKzIkIp3LeOAc1Xg58p7KhBjNnlQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796575016;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=xEFjLzM+Ii5Xl8ddStSTdOSajl7InP4BqRFLI8Lkgm8=;
	b=qaGZs0a46pAP7mS7xKyp/4hxKQ4sRt9qDDT7ZZ++2ve/PTMMXGU1XWpQn/5SlBE+eer0
	 XDaSDPvvRe+FQ3LpbnyoVgyeIXlN0fpxTdOOjT2aasczzm/xMqIcSotmoLgfv+K861giS
	 iCBClNg8u+EOU6lNeaYvBzVsxRoyebFb31rLHK5p4y+3T0nVDMEBo+/WbscxQ9k2EzGQh
	 tr5u0urBuxfsczSSHTpYd/bShrNnHtZEctV8umf9ybjf2aDmX2MltYt3e3FiEivuA9NVL
	 M9xI/yy2oeAAPLGf1rseVxlnyuZxvUOYywxvlZ0gG4tJIiOFbk6FZcUWz3j6yZsHNgA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hNeLbZZP;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB247606A321
	for <virtualization@lists.linux.dev>; Sun,  6 Dec 2026 16:36:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BB247606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hNeLbZZP
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4a214c5c4c0so25908305e9.3
        for <virtualization@lists.linux.dev>; Sun, 06 Dec 2026 08:36:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796575014; x=1797179814; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=xEFjLzM+Ii5Xl8ddStSTdOSajl7InP4BqRFLI8Lkgm8=;
        b=hNeLbZZPQRVgPbEHKZgOMw8Gz56SLMMzX6WlMNYOX6R+yibB0GeZQqcO5MnDdBmV5H
         G6GKiRbLaxVxcogs0puPHV8MVrBLMT33+dH6AowEpVnnHPHUGMWObC/22KY3mZNxucje
         46I748birX5olADazV3vB+W6H/vlSOiRU2sSoSSVj0gTFAQUJJqazaX7b1UzGuXXULJy
         JZQhVfodhp/66lMmvctP1xOxuASMBhGrL+kB0IL6vMt4JR9EBcG0qUPPCgbOahrBgMZ6
         o7SKgi0zAbNu5uunGLnZJ63lcUsynsCXgChT15nU26vOl+yQ4WhZgIkr3TbPUuE/HSzQ
         mM4Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796575014; x=1797179814;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xEFjLzM+Ii5Xl8ddStSTdOSajl7InP4BqRFLI8Lkgm8=;
        b=QR2FGKTT+PgRKSC5pjzkh895LxrjbWw/N+0raLkNdhuE4XL943t0rEMz92DJJn8SkU
         ycx9GfAp8a9AZXpjmTdgfQBYnjsmere5QzqDliF71RI8Z0lppfPfUOqZgwUNuWBEsxyR
         MlBDptg72CljntHiHgcMKuGQgEPcGU1zPy4bFLNOtzUvml4KDW+nXd+ckKuUCxZtf6WF
         TIOeP07wR0kqAWdf0RxDyUR7dKt3p0ci5Ce0CN/kKIZKqZNCawXczA0BCr822Oc+BUtL
         U9ujWAowfpEmQmRxJVsze0chtdtGwqNT2dHYpDv4N/x9vUPl5kVgDKdRew7rz7yASPRr
         2MtA==
X-Forwarded-Encrypted: i=1; AL+hErF/tjhGFZ9NmnPNoMdI5WC8cVxMpwx8RBBLfULa1REz0SmkqqkydIKYusJahncbDVo5X5AAbZ65KPADlSiLqQ==@lists.linux.dev
X-Gm-Message-State: APuU4Z+kGb5/Q8SI0Xqybi685If7xzPp4FuXz2Gpe5A+ITwdu6YuyMMU
	R991t6DrGKvOqrFjpwfWMWxrZ0wJn9uKAH4gyUJjHKMjTo7SER1XOSOa
X-Gm-Gg: AZFdTZdy6RwXZgdTREvFvTt+MCNDTbqE58JurzEjZZwBKA9Ul+qrRk/sj1H+up5Mf21
	Q/jMyi7Bovbmaex7qRDvLlEepaksfvYp5oOZtvoH7JNgEH6ChNNCALhQgUi7b9PK4iniIjQMAm7
	IaBUmOEjsKZxsz6K1FmCKmeBLu/YQ5kL8NXuQCFXHy8xwrb6R5768FVRr8DcgT+lA3ozBVSP0I3
	ZILyWxUnopjYl4GVpHit71PH4rS2rrwO4qtoGmOS5VGY1jqMJQi7ny6hcUiTUYpvbBD/UqhjGUg
	/nLYIJqG0ORoZ73Y1gQJbmL68D0O8W6jWRU1T08fwpBErq0EquSMFZZyoq6D5DTi0i7bNkPf5sL
	MtCOxiQtb5ybKhEsFK9sL1ebil5NHH9ZmCTqbvgsENLioo6Qu+q8FN86D2VvvOVzTS33lQ8e/wc
	+YZcsUHjFA9zP55uLQ/vcVkLqmckZdB0IBciys6ruMOwJWlDfcCDW1/WZptFliVfKyBRVv4gI2P
	Fa1jMFpQa3OuWvd7lLi0HBMcSHQAkZ0cKUmN2v5xmdGPYqYnuGmdLg/r2gmUVl2vP3SR5Tema6e
	iXXId2R+S1cBAW1UF6EDqTOTGTY=
X-Received: by 2002:a05:600c:1d15:b0:4bb:7581:2bb9 with SMTP id 5b1f17b1804b1-4bbeb8dd644mr171282985e9.22.1796575014051;
        Sun, 06 Dec 2026 08:36:54 -0800 (PST)
Received: from fedora ([2a0e:424:154a:0:edd7:fad2:eec4:4c5b])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe06edeb7sm543103115e9.11.2026.12.06.08.36.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 08:36:53 -0800 (PST)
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
Subject: [PATCH v2 0/2] bitmap: add bitmap_all_set()/bitmap_all_clear() and use in virtio-mem
Date: Sun,  6 Dec 2026 17:36:39 +0100
Message-ID: <20261206163641.430682-1-alessiomaroni0@gmail.com>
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

Add bitmap_all_set() and bitmap_all_clear() helpers to <linux/bitmap.h>,
with selftests in lib/test_bitmap.c, and refactor virtio-mem subblock
state checks to use them.

Changes in v2:
- Add both helpers to the bitmap overview table.
- Extend selftests to cover constant-argument and boundary cases.
- Remove a duplicate test_zero_nbits() invocation.

Testing:
- make W=1 lib/test_bitmap.o
- make W=1 drivers/virtio/virtio_mem.o
- make W=1 bzImage
- Booted QEMU with CONFIG_TEST_BITMAP=y: all 454556 bitmap tests passed,
  including the new helper tests.
- Booted QEMU with a virtio-mem device: device initialization succeeded.
  Actual runtime memory plugging was not verified.

Alessio Maroni (2):
  bitmap: add bitmap_all_set() and bitmap_all_clear()
  virtio-mem: use bitmap_all_set() and bitmap_all_clear()

 drivers/virtio/virtio_mem.c | 11 ++-------
 include/linux/bitmap.h      | 49 +++++++++++++++++++++++++++++++++++++
 lib/test_bitmap.c           | 42 +++++++++++++++++++++++++++++++
 3 files changed, 93 insertions(+), 9 deletions(-)

-- 
2.56.1

