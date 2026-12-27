Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798394630;
	b=J+Gipcae3HT3pd7L51Au5DxQluhy4vQK7ZRkd99SN3FC/lRr95LftM2nVz3vhbw/pLc1
	 Vw0rUHyULZcWagxGqfmLZA4rov5LrLplRDjxM174vnEkfOxgX6YtNtifwvpJ1QTc2cj5p
	 kKraNUkZn84ouYO8xpVUJkiT1moJ7Pcy2dFHC1Tbph2bFRDFQt7fo8hlN+UwjmQ17eKqQ
	 TUnxmpQkayTKHeN+cDCbSvSKigbg70G+/kJv0bD7xyYS06ib2m/75Txapj0nxUJMzpSeP
	 i/5QmFp7GkfNwtT7V8DQRNZlrK0ls+WcNT+7Q6AKaCmX1waqfiG4JCe5i942qjntA2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798394630;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=wK1DUmcoHI3C0RVYmihmcLkV5KRrKHe5ebF9lZk44Do=;
	b=4QymRuVIOkrz/kIYvt3AMuFC6/n4qUh5EQ8colRetSUKfZnvA3pJEyEiDbe4WhWJsApK
	 PQ4bsM5YeLLpvcENO9TyEXIuZjcP9KcY9Ay66U0JYV9pqKRMtqmk6B5bv1P+EMkU05Ewh
	 sXcKUR/5VIjtEz/lSoyw3nOudybPUY7tSVgd+kvNXJHJORm7uZfnOBc8IyRpli4CDh1/z
	 b1+bv7H8liXJXw68zyhwOrBEc6wMrK0ffrBbNqX9wdaEHeyu0W9P0jishD3+8FJqPsbqj
	 dZsp9yJeIV4ArOckuQ+l8nhVFkUaEeoUjoLmPEYePMc7Sw9pSQCNTag0ChRpJbVzFfA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Nz9fmfwe;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8CCC606A323
	for <virtualization@lists.linux.dev>; Sun, 27 Dec 2026 18:03:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C8CCC606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Nz9fmfwe
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bd8c5f3c53so32527345e9.0
        for <virtualization@lists.linux.dev>; Sun, 27 Dec 2026 10:03:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798394628; x=1798999428; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wK1DUmcoHI3C0RVYmihmcLkV5KRrKHe5ebF9lZk44Do=;
        b=Nz9fmfweK/D5fE22Ga0zgMVQzzSTG2vKtd4q0pexzr8R7y1I87ZQpW58U5rtaSgHZz
         1ItDrfSALUmRZb2PhYHp4SGnBSkWoTMqq0wdAD61dL4/+kPgpmgpaZqcdBPT+OH7aS3Y
         gH2wn6ectMVD2GAD6Zo66BhXR1+Ens75vdVYN3FAxwUsfIaKBZMpr7hg8v8ByuQaueHk
         Gzs7kskOB8Nlk6DyGMP5gGZOt2Tpcj209x3ztcovtjmpUYhlKM5zHkb8HDxRqhEv1Xre
         sGLDZbDfmUH2SUVFjo5j//QZg2wSw8mzehouURRE7Gbldoa5zAdYuVlmFqzPCZJTveGE
         vkSA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798394628; x=1798999428;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=wK1DUmcoHI3C0RVYmihmcLkV5KRrKHe5ebF9lZk44Do=;
        b=WR8Je+jSCyG8aEhcdnvLx77Xg3tzNcjPAkhjUGhgTI3gXAyrJq12uYcjJlnb5YgUzw
         e+SahJcVEHpwdpfc7IaFcljA3Y/yldA2FeENXSuPl6Yr5pkDvIPL6tt6GFwDUDuJyVzz
         GdkK7F8KCEwcx1MRU5AqJuW7WNcxc5R2x+aBXaY8+gMwKCL2NoUEkMGbdTc+vpY0+aFS
         IVh52OmQZ5fpE2nGVC27fjfRv/NtSre+HhNMzHEjaz3Qc7IxEhGByHZOCKM2zPP8ZuA9
         mCjJXLTD+NfnO3GhetlpjoFH1A3MZNigEoF72MHIK7EE+IudTJsAXWBX/85QMR7YOXX9
         Slbg==
X-Forwarded-Encrypted: i=1; AL+hErF73vnxEnOSqb1wzkIOACmd8vtvQgE0bGK60tLxZSphSf6apJtzOTWRWo2O0rNTSrBzySjvNbHYBl6uEy3p+Q==@lists.linux.dev
X-Gm-Message-State: AB4q+uFQT9v29tXLEQmjZreMCL1K66l8l7V2l+NVh4W7rBMeO+DdovZo
	15tmA0Gv+4p4a+Vr9OhMibXuIOOEbekGgxqvBc8n9DKAoD+KKjiJkLIC
X-Gm-Gg: AZFdTZdLeblzm5n2Ci8QNRNFVRhKpbtO4oUYg37+Gmd/KIo4eCGe8VhacUrJVkL1xae
	CqcGQNqV8iBEWF7pZyX4Sa5uVx8b9nI2qtxsJ2mvN9eSKAyS2qKuEFABaRtDrctE+r//Sq0SaNu
	brlMvFkLJ0vyVE2kV7fFeA5l7f156qN+6Xg2KT1rTjBktKO4FY26ZwFg82CCZtfhPzfYUYh2Jao
	PjmUY0VzGG39YGLdtBjR+dac+Z4Ecxj0gj4KQ2k9lQnO4FUF+MTVE1y/Q+rNhZ5rTK9DcJTciob
	rEm4AzJuKk/oGJNu3Fe/LflLkIzvnYPhqB8zHinxWCJQAQLGuw89Bqqyy6hnurXU46caA6BWAXk
	ZHmYIAFdh71VnRozjC52GNvbgLeqW9/ViI75KcFm8/v6cTcS19y/u2dfvAWz2QoSVBBidjkyKBM
	2yFKOcrXAXbZl6Qu/lj5fx+8ShnLJcIhslFPEfDle13G8wM0z9N+GtNn5xyJ60DEF4BgFrU15rV
	RmK67ICLM66oHfvJgFEa/jfwpqbr5v9PNrq+XcyVWMqEubfr5YXAmp55hPVTjs87ogFfXkfw9h9
	+JeYGjas4Ewxvb1OALeOPhTbGJoJU6TCyoqH2UUSsRfetkdF
X-Received: by 2002:a05:600c:1d01:b0:4bd:8156:d080 with SMTP id 5b1f17b1804b1-4bdcf8ba139mr287882805e9.7.1798394627992;
        Sun, 27 Dec 2026 10:03:47 -0800 (PST)
Received: from fedora ([2a0e:424:1894:0:1f95:4ca9:4558:4644])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdcebd9c2csm353897325e9.2.2026.12.27.10.03.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 10:03:47 -0800 (PST)
From: Alessio Maroni <alessiomaroni0@gmail.com>
To: yury.norov@gmail.com,
	akpm@linux-foundation.org,
	david@kernel.org,
	mst@redhat.com,
	jasowang@redhat.com,
	eperezma@redhat.com
Cc: linux-kernel@vger.kernel.org,
	virtualization@lists.linux.dev,
	Alessio Maroni <alessiomaroni0@gmail.com>
Subject: [PATCH v6 2/2] virtio-mem: use bitmap_empty_from() and bitmap_full_from()
Date: Sun, 27 Dec 2026 19:03:44 +0100
Message-ID: <20261227180344.65232-3-alessiomaroni0@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261227180344.65232-1-alessiomaroni0@gmail.com>
References: <20261227180344.65232-1-alessiomaroni0@gmail.com>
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

Replace the open-coded bit-search checks with
bitmap_full_from() and bitmap_empty_from().

Signed-off-by: Alessio Maroni <alessiomaroni0@gmail.com>
---
 drivers/virtio/virtio_mem.c | 11 ++---------
 1 file changed, 2 insertions(+), 9 deletions(-)

diff --git a/drivers/virtio/virtio_mem.c b/drivers/virtio/virtio_mem.c
index b28d2da7d5b6..47754e838bf7 100644
--- a/drivers/virtio/virtio_mem.c
+++ b/drivers/virtio/virtio_mem.c
@@ -547,12 +547,7 @@ static bool virtio_mem_sbm_test_sb_plugged(struct virtio_mem *vm,
 {
 	const int bit = virtio_mem_sbm_sb_state_bit_nr(vm, mb_id, sb_id);
 
-	if (count == 1)
-		return test_bit(bit, vm->sbm.sb_states);
-
-	/* TODO: Helper similar to bitmap_set() */
-	return find_next_zero_bit(vm->sbm.sb_states, bit + count, bit) >=
-	       bit + count;
+	return bitmap_full_from(vm->sbm.sb_states, bit, bit + count);
 }
 
 /*
@@ -564,9 +559,7 @@ static bool virtio_mem_sbm_test_sb_unplugged(struct virtio_mem *vm,
 {
 	const int bit = virtio_mem_sbm_sb_state_bit_nr(vm, mb_id, sb_id);
 
-	/* TODO: Helper similar to bitmap_set() */
-	return find_next_bit(vm->sbm.sb_states, bit + count, bit) >=
-	       bit + count;
+	return bitmap_empty_from(vm->sbm.sb_states, bit, bit + count);
 }
 
 /*
-- 
2.98.0

