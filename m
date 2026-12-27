Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798394629;
	b=TUq1e7UqSr9h/3WNophceyE+mnVHbHrSctcg5+1CMIi7K6n1V2sWl21FNqlbdgU8dAT0
	 oNWMe8WcU7n5iJ95AR3TNb2p1QULwaXZ5ejd84c39pDr2NSmICW6YfvJ9h6Rhw/kOfCSF
	 IhQNXaPhgbnHyprhfi/xRW7zeQv34gkWLfTSiaLV7kURoW2mQt9Ahj9jLGAhvj+g9n2uB
	 WdB3GGBKMHg3OTaGAzVPCbTydnliQq514uD9d9gNMTibReW0u4XtFM7tpaSH4DPDC+52Z
	 amKJrBlm14BfBH07sIPtpo3JSluq68tPKcOLYviBP1aYKNN566+OeHuKZBUu02QqgFQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798394629;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=1/yFAkGkxZNAgTIL57OXRZI1FsD46LjNoaIEnl5N82A=;
	b=FU6cR825MQ6Ii3eIlf87dqTKArvSwLyVYJwJwpgY5/Iz+4r6hlGEUokeVZz3VpFZ+iuC
	 7iaF/LWZiIPFwd02EkZE8TAk+uP2encnT77FaaAA8dn6YaM/r7JjejJ4dE36Ii38ZzkfL
	 5MTrBek9ts0MYyVqd6gDDjZi8IGa1186jCwma2F/gN2LXNnhr2N0f7O+KpL1ft2KGwS5s
	 U7hbcA482MhPp6QCVwsR7SXQojConu9I3u7M4ZuojOUbZvByKeOWJV1YfUdyl5AAIa6vU
	 ZkAm3rqA6buszGrO5b6fVLb1Z9rknqZvq8CRCnBuzvsr0j26Ox2K4ZLe3xB7BcBNQUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=O5OE4fOu;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1FCD606A324
	for <virtualization@lists.linux.dev>; Sun, 27 Dec 2026 18:03:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A1FCD606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=O5OE4fOu
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bd882d75dcso39653765e9.0
        for <virtualization@lists.linux.dev>; Sun, 27 Dec 2026 10:03:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798394627; x=1798999427; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1/yFAkGkxZNAgTIL57OXRZI1FsD46LjNoaIEnl5N82A=;
        b=O5OE4fOuwbpPxmoVfmeiuEWz/yv/8u6arp0OtPpBw3bCyVGjpQk7giwDmf7hEaqaKM
         twyiluyHy+Y+HBM1WXWWGpAVZkBdnDIc8ypgYnwTl4pz91SeNkb8aYgEur49iUTOpVck
         mKy/rfEAP/QnY29vm49vIX8FGefp0gvsSZgOTLGGt8GjPOZJDWIPLkpPW/puXPT39T61
         ZBCWelWjvF6Xx5AfwQsBb/DmTiBKYBysfOpvYOXxfdAcnQniPrRjhmgljgZsMYjMAeXL
         t675IEcaIzQmxRAq12OnqfLXSGbMJ9c8IfqZhwM75YVP0liVYE9jfVFZhcHRbmpvYqT8
         ByFA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798394627; x=1798999427;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=1/yFAkGkxZNAgTIL57OXRZI1FsD46LjNoaIEnl5N82A=;
        b=cDNYbJ3G88on10y5efDbAuWfARP34V9NK1Wpl9LvKnB+M21yvwiPwJPkPPGQMaWN8V
         LeTrK2fp2zmkVcqqBymDP0ZC+qEtYtCreKRGi9nBaR2EahFC0wtL7TIZ6HLpZgRxKuiU
         ECImXbJAm+i7G79GTQ5FJJCosNeH1GKZ6ECNKIUoX/RE65ICrwJJBljAYXA4p3ldnGVL
         femyppnP/D/Sc7ZUf4GFtrC7Eg+gjBt9yuzLxWxXu1ZL5sdznAKhicuI9tZuVPspKro/
         Gz0dMALuu/dHZOLv4/F48d4thfCAOooa5mAYqtJVui8hxBQ8b4zj+bT7VWUwwOLRyuCS
         rRGg==
X-Forwarded-Encrypted: i=1; AL+hErEjXubJc6jq2qX9z7r/M4zo5/faK3FwPWxLdhWZZL2lGSnfm/c3+LgmKUgYlxT8B/CP6js6Elf7YKJrxVtyMQ==@lists.linux.dev
X-Gm-Message-State: AB4q+uEqTp5hWCzxtzQIDjvEG5EBh6I5FKEVVGY8cmar5ETvS6dRKkXq
	24aGseIJLxdrEvxx40+U0ObiVtQw91+0qtsXVtiWl8/Hd+WKBmi8BmL1NV7wKLhZKSE=
X-Gm-Gg: AZFdTZcpcegBDh+wnCApICMhqy5ulKek+DUnX6/qWYGC1UDxI8tKMgrcJvI8ftG0Oez
	bogElBbcaVOPA2I+qFRAw/0ymnkSAcQ61J1dU6KY63dDTRUkgyfBzmfoL5cKjpC5JCAU9UWa6ya
	2tYx4r1YkRLQHbP/aeYlYKRQPDK6J/5DprlN/yuZG/BmftyiJvv7Hmu96tB5CxVr+irDhIj3afb
	mZK1s+OSBvT6qznlvSOhEIhRnXCLZC7XOQO/7XX8DQMf85v9uVrpnsnPb+9njY9yEc1Jmj9/1pq
	zd2OpHYrjR0ObhpeSKC9AGyXHsIzv0csSrULkswbvm4BekKg5y99A43op4QBpYQjfV9G3Cv8fXE
	APi/+ac8dt3AqMWoW0CDxSOCizevn2mn8MrK8p6EhdnFgcxL83hxA1Eqk5Tezhaus/szmWOWmBS
	OXyR29Wt6J4HDRP7GeSdwFmLMfVE+UySb54hCbMHUQnOwjQ0V9xqLrP2EQ3LRD2Si+rZcxLj30p
	EKLUnSxPmT4Uo/EKDQeN3yJOiZ2Nur8AzdOKUshkhAgaKTGODc0j+/cNtOt91/7er/4sM9H07+7
	E2Y5eLKF6uej9FaQKH0vHUl04i2DbbEA3a8LHDflEAI0c1h/
X-Received: by 2002:a05:600c:348c:b0:4bc:1be9:99bc with SMTP id 5b1f17b1804b1-4bdcf8aaeb5mr301349895e9.12.1798394626946;
        Sun, 27 Dec 2026 10:03:46 -0800 (PST)
Received: from fedora ([2a0e:424:1894:0:1f95:4ca9:4558:4644])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdcebd9c2csm353897325e9.2.2026.12.27.10.03.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 10:03:46 -0800 (PST)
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
Subject: [PATCH v6 1/2] bitmap: add bitmap_empty_from() and bitmap_full_from()
Date: Sun, 27 Dec 2026 19:03:43 +0100
Message-ID: <20261227180344.65232-2-alessiomaroni0@gmail.com>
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

Add bitmap_empty_from() and bitmap_full_from() to check whether all
bits in a specified bitmap region are respectively clear or set.

Remove tests for empty intervals, as start >= end is a caller error.
Keep exhaustive coverage of non-empty intervals.

Suggested-by: Yury Norov <yury.norov@gmail.com>
Signed-off-by: Alessio Maroni <alessiomaroni0@gmail.com>
---
 include/linux/bitmap.h | 39 ++++++++++++++++++
 lib/test_bitmap.c      | 92 ++++++++++++++++++++++++++++++++++++++++++
 2 files changed, 131 insertions(+)

diff --git a/include/linux/bitmap.h b/include/linux/bitmap.h
index 08de1467367e..c1c1a7cdd7ce 100644
--- a/include/linux/bitmap.h
+++ b/include/linux/bitmap.h
@@ -62,6 +62,8 @@ struct device;
  *  bitmap_weight_from(src, start, end)         Hamming Weight starting from @start
  *  bitmap_set(dst, pos, nbits)                 Set specified bit area
  *  bitmap_clear(dst, pos, nbits)               Clear specified bit area
+ *  bitmap_empty_from(map, start, end)          Check if all bits in [start, end) are clear
+ *  bitmap_full_from(map, start, end)           Check if all bits in [start, end) are set
  *  bitmap_find_next_zero_area(buf, len, pos, n, mask)  Find bit free area
  *  bitmap_find_next_zero_area_off(buf, len, pos, n, mask, mask_off)  as above
  *  bitmap_shift_right(dst, src, n, nbits)      *dst = *src >> n
@@ -576,6 +578,43 @@ void bitmap_clear(unsigned long *map, unsigned int start, unsigned int nbits)
 		__bitmap_clear(map, start, nbits);
 }
 
+/**
+ * bitmap_empty_from - check if all bits in a region are clear
+ * @map: address to the bitmap memory region
+ * @start: bit offset of the region (inclusive)
+ * @end: end bit offset of the region (exclusive)
+ *
+ * Return: true if all bits in [@start, @end) are clear, false otherwise.
+ */
+static __always_inline
+bool bitmap_empty_from(const unsigned long *map, unsigned int start,
+		       unsigned int end)
+{
+	if (small_const_nbits(end) && start < end)
+		return !(*map & GENMASK(end - 1, start));
+
+	return find_next_bit(map, end, start) >= end;
+}
+
+/**
+ * bitmap_full_from - check if all bits in a region are set
+ * @map: address to the bitmap memory region
+ * @start: bit offset of the region (inclusive)
+ * @end: end bit offset of the region (exclusive)
+ *
+ * Return: true if all bits in [@start, @end) are set, false otherwise.
+ */
+static __always_inline
+bool bitmap_full_from(const unsigned long *map, unsigned int start,
+		      unsigned int end)
+{
+	if (small_const_nbits(end) && start < end)
+		return (*map & GENMASK(end - 1, start)) ==
+			GENMASK(end - 1, start);
+
+	return find_next_zero_bit(map, end, start) >= end;
+}
+
 static __always_inline
 void bitmap_shift_right(unsigned long *dst, const unsigned long *src,
 			unsigned int shift, unsigned int nbits)
diff --git a/lib/test_bitmap.c b/lib/test_bitmap.c
index ba09d057f47f..2808fbbe53d2 100644
--- a/lib/test_bitmap.c
+++ b/lib/test_bitmap.c
@@ -1570,6 +1570,97 @@ static void __init test_zero_nbits(void)
 	ret = find_random_bit(NULL, 0);
 }
 
+static void __init test_bitmap_empty_full_from(void)
+{
+	DECLARE_BITMAP(bmap, 300);
+	unsigned int start, end, bit;
+	bool expected_full, expected_empty;
+
+	bitmap_zero(bmap, 300);
+	expect_eq_uint(true, bitmap_empty_from(bmap, 0, BITS_PER_LONG));
+	expect_eq_uint(false, bitmap_full_from(bmap, 0, BITS_PER_LONG));
+	expect_eq_uint(true, bitmap_empty_from(bmap, 8, BITS_PER_LONG));
+	expect_eq_uint(true, bitmap_empty_from(bmap, 0, 1));
+	expect_eq_uint(true, bitmap_empty_from(bmap, BITS_PER_LONG - 1, BITS_PER_LONG));
+
+	bitmap_set(bmap, 0, BITS_PER_LONG);
+	expect_eq_uint(true, bitmap_full_from(bmap, 0, BITS_PER_LONG));
+	expect_eq_uint(false, bitmap_empty_from(bmap, 0, BITS_PER_LONG));
+	expect_eq_uint(true, bitmap_full_from(bmap, 8, BITS_PER_LONG));
+	expect_eq_uint(true, bitmap_full_from(bmap, 0, 1));
+	expect_eq_uint(true, bitmap_full_from(bmap, BITS_PER_LONG - 1, BITS_PER_LONG));
+
+	bitmap_zero(bmap, 300);
+	bitmap_set(bmap, 0, 4);
+	bitmap_set(bmap, 12, 20);
+	expect_eq_uint(true, bitmap_empty_from(bmap, 4, 12));
+	expect_eq_uint(false, bitmap_empty_from(bmap, 3, 12));
+	expect_eq_uint(false, bitmap_empty_from(bmap, 4, 13));
+
+	bitmap_fill(bmap, 300);
+	bitmap_clear(bmap, 4, 8);
+	expect_eq_uint(false, bitmap_full_from(bmap, 4, 12));
+	expect_eq_uint(true, bitmap_full_from(bmap, 0, 4));
+	expect_eq_uint(true, bitmap_full_from(bmap, 12, 32));
+
+	bitmap_zero(bmap, 300);
+	bitmap_set(bmap, 3, 17);
+	bitmap_set(bmap, 60, 12);
+	bitmap_set(bmap, 128, BITS_PER_LONG);
+	bitmap_set(bmap, 255, 1);
+	bitmap_set(bmap, 299, 1);
+
+	expect_eq_uint(true, bitmap_full_from(bmap, 3, 4));
+	expect_eq_uint(false, bitmap_full_from(bmap, 2, 3));
+	expect_eq_uint(true, bitmap_empty_from(bmap, 2, 3));
+	expect_eq_uint(false, bitmap_empty_from(bmap, 3, 4));
+
+	/* Single-bit intervals beyond the first unsigned long */
+	expect_eq_uint(true, bitmap_empty_from(bmap, 127, 128));
+	expect_eq_uint(false, bitmap_empty_from(bmap, 128, 129));
+	expect_eq_uint(false, bitmap_full_from(bmap, 127, 128));
+	expect_eq_uint(true, bitmap_full_from(bmap, 128, 129));
+	expect_eq_uint(true, bitmap_full_from(bmap, 255, 256));
+	expect_eq_uint(false, bitmap_empty_from(bmap, 255, 256));
+	expect_eq_uint(true, bitmap_full_from(bmap, 299, 300));
+	expect_eq_uint(false, bitmap_empty_from(bmap, 299, 300));
+
+	expect_eq_uint(true, bitmap_full_from(bmap, 3, 20));
+	expect_eq_uint(false, bitmap_full_from(bmap, 3, 21));
+	expect_eq_uint(false, bitmap_full_from(bmap, 2, 20));
+	expect_eq_uint(true, bitmap_full_from(bmap, 60, 72));
+	expect_eq_uint(false, bitmap_full_from(bmap, 59, 72));
+	expect_eq_uint(false, bitmap_full_from(bmap, 60, 73));
+	expect_eq_uint(true, bitmap_full_from(bmap, 128, 128 + BITS_PER_LONG));
+	expect_eq_uint(false, bitmap_full_from(bmap, 127, 128 + BITS_PER_LONG));
+	expect_eq_uint(false, bitmap_full_from(bmap, 128, 129 + BITS_PER_LONG));
+	expect_eq_uint(true, bitmap_empty_from(bmap, 20, 60));
+	expect_eq_uint(true, bitmap_empty_from(bmap, 72, 128));
+	expect_eq_uint(true, bitmap_empty_from(bmap, 128 + BITS_PER_LONG, 255));
+	expect_eq_uint(false, bitmap_empty_from(bmap, 128 + BITS_PER_LONG, 256));
+	expect_eq_uint(true, bitmap_empty_from(bmap, 256, 299));
+	expect_eq_uint(false, bitmap_empty_from(bmap, 256, 300));
+
+	for (start = 0; start < 300; start++) {
+		for (end = start + 1; end <= 300; end++) {
+			expected_full = true;
+			expected_empty = true;
+
+			for (bit = start; bit < end; bit++) {
+				if (!test_bit(bit, bmap))
+					expected_full = false;
+				else
+					expected_empty = false;
+			}
+
+			expect_eq_uint(expected_full,
+				       bitmap_full_from(bmap, start, end));
+			expect_eq_uint(expected_empty,
+				       bitmap_empty_from(bmap, start, end));
+		}
+	}
+}
+
 #undef TEST_BIT_LEN
 
 static void __init selftest(void)
@@ -1607,6 +1698,7 @@ static void __init selftest(void)
 	test_for_each_set_clump8();
 	test_for_each_set_bit_wrap();
 	test_bitmap_find_next_zero_area_off();
+	test_bitmap_empty_full_from();
 }
 
 KSTM_MODULE_LOADERS(test_bitmap);
-- 
2.98.0

